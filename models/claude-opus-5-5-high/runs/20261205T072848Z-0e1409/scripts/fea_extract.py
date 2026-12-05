#!/usr/bin/env python3
"""W3: post-process CalculiX .dat results of the CL-1 finger decks.

Writes RR/evidence/fea/summary.csv, per-job JSON extracts, L2 curve CSVs and
PNG plots.  Labels: every FE number is 'simulated'; EB/plate/torque numbers
are 'analytical'; material inputs carry their own published/assumed status.
"""
import csv
import glob
import json
import math
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
RR = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(RR, "design"))
sys.path.insert(0, HERE)
import params as P  # noqa: E402
from fea_build import MATERIALS  # noqa: E402

SCR = os.path.join(RR, "scratch", "fea")
EVD = os.path.join(RR, "evidence", "fea")
CLAMP_EXCL = 1.0   # mm: elements with centroid within this distance of the clamp are excluded from 'offclamp' peaks
REV = str(P.REVISION)
V2 = REV.startswith("v2")
PREFIX = f"{REV}_" if V2 else ""
PREF_MAIN = 200.0 if V2 else 60.0   # reference pull-off load of the main decks
SUF = f"_{REV}" if V2 else ""       # suffix for revision-level evidence files
MU = (0.2, 0.3, 0.4)  # assumed friction range ring/finger (PETG on PETG, dry) - ASSUMED


def parse_dat(path):
    blocks = []
    cur = None
    with open(path) as f:
        for line in f:
            s = line.strip()
            if " for set " in s and " and time " in s:
                kind = s.split("(")[0].strip()
                setname = s.split(" for set ")[1].split(" and time ")[0].strip()
                t = float(s.split(" and time ")[1])
                cur = dict(kind=kind, set=setname, time=t, rows=[])
                blocks.append(cur)
                continue
            if cur is None or not s:
                continue
            if s.startswith("S T E P") or s.startswith("INCREMENT"):
                cur = None
                continue
            try:
                cur["rows"].append([float(v) for v in s.split()])
            except ValueError:
                cur = None
    return blocks


def by(blocks, kind, setname):
    out = {}
    for b in blocks:
        if b["kind"].startswith(kind) and b["set"] == setname:
            try:
                out[round(b["time"], 6)] = np.array(b["rows"], dtype=float)
            except ValueError:
                pass  # ragged (truncated) block
    return out


def principal_max(E):
    # ccx prints tensor strain components exx eyy ezz exy exz eyz
    out = np.empty(len(E))
    for i, (xx, yy, zz, xy, xz, yz) in enumerate(E):
        m = np.array([[xx, xy, xz], [xy, yy, yz], [xz, yz, zz]])
        out[i] = np.linalg.eigvalsh(m)[-1]
    return out


def vonmises(S):
    xx, yy, zz, xy, xz, yz = S.T
    return np.sqrt(0.5 * ((xx - yy) ** 2 + (yy - zz) ** 2 + (zz - xx) ** 2) + 3 * (xy ** 2 + xz ** 2 + yz ** 2))


# ip -> corner extrapolation for 2x2x2 Gauss (C3D20R). ccx ip order assumed
# xi fastest, then eta, then zeta; checked against ccx .frd nodal values (see
# extrapolation_check in the extracts).
_G = [(-1, -1, -1), (1, -1, -1), (-1, 1, -1), (1, 1, -1), (-1, -1, 1), (1, -1, 1), (-1, 1, 1), (1, 1, 1)]
_C = [(-1, -1, -1), (1, -1, -1), (1, 1, -1), (-1, 1, -1), (-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1)]
_X = np.array([[(1 + math.sqrt(3) * c[0] * g[0]) * (1 + math.sqrt(3) * c[1] * g[1]) * (1 + math.sqrt(3) * c[2] * g[2]) / 8
                for g in _G] for c in _C])


def corner_values(A):
    """A: rows (elem, ip, 6 comps) sorted -> (elem ids, corner array nel x 8 x 6)"""
    el = A[::8, 0].astype(int)
    V = A[:, 2:8].reshape(-1, 8, 6)
    return el, np.einsum("ci,eik->eck", _X, V)


def strain_metrics(S, E, meta, z_root):
    nodes, elems = _mesh(meta["job"])
    el, Ec = corner_values(E)
    _, Sc = corner_values(S)
    zc = np.array([[nodes[n][2] for n in elems[e - 1][:8]] for e in el])
    Ef = Ec.reshape(-1, 6)
    Sf = Sc.reshape(-1, 6)
    zf = zc.reshape(-1)
    ep = principal_max(Ef)
    vm = vonmises(Sf)
    ezz, szz = Ef[:, 2], Sf[:, 2]
    # integration-point (unextrapolated) peaks for reference
    ep_ip = principal_max(E[:, 2:8])
    res = {"eps1_max_ip_all": float(ep_ip.max())}
    for tag, mask in (("all", np.ones(len(zf), bool)), ("offclamp", zf < z_root - CLAMP_EXCL)):
        i = int(np.argmax(np.where(mask, ep, -1e9)))
        res[f"eps1_max_{tag}"] = float(ep[i])
        res[f"eps1_max_{tag}_z"] = float(zf[i])
        res[f"ezz_max_{tag}"] = float(np.max(np.where(mask, ezz, -1e9)))
        res[f"szz_max_{tag}"] = float(np.max(np.where(mask, szz, -1e9)))
        res[f"vm_max_{tag}"] = float(np.max(np.where(mask, vm, -1e9)))
    # hook region (below band top) peak, to locate hook-root concentration in L2
    mh = zf < meta["geometry"]["z_band_top"]
    res["eps1_max_hookzone"] = float(np.max(np.where(mh, ep, -1e9)))
    # beam-fit root strain: per corner-z level, max ezz over z in [root-4, root-1];
    # linear fit evaluated at the root (mesh-robust; excludes clamp singularity)
    zs = np.round(zf, 6)
    lev = sorted(set(z for z in zs if z_root - 4.0 <= z <= z_root - 1.0))
    if len(lev) >= 2:
        mx = [float(np.max(ezz[zs == z])) for z in lev]
        c1, c0 = np.polyfit(lev, mx, 1)
        res["ezz_root_beamfit"] = float(c1 * z_root + c0)
        mx1 = [float(np.max(ep[zs == z])) for z in lev]
        c1, c0 = np.polyfit(lev, mx1, 1)
        res["eps1_root_beamfit"] = float(c1 * z_root + c0)
    return res


def radial(meta, xyz, u):
    x, y = xyz[0] + u[0], xyz[1] + u[1]
    return math.hypot(x, y) if meta["variant"] == "curved" else x


def analyse(job):
    d = os.path.join(SCR, job)
    meta = json.load(open(os.path.join(d, job + ".json")))
    g = meta["geometry"]
    blocks = parse_dat(os.path.join(d, job + ".dat"))
    rf = by(blocks, "forces", "BAND")
    rroot = by(blocks, "total force", "ROOT")
    uedge = by(blocks, "displacements", "HOOKEDGE")
    ubot = by(blocks, "displacements", "HOOKBOT")
    uband = by(blocks, "displacements", "BANDFULL")
    S = by(blocks, "stresses", "EALL")
    E = by(blocks, "strains", "EALL")
    times = sorted(rf)
    out = dict(job=job, meta={k: meta[k] for k in ("variant", "bc", "material", "temperature_c", "mesh_level",
                                                  "n_nodes", "n_elems", "E", "nu", "E_status", "P_ref_N",
                                                  "pressure_MPa", "strip_area_mm2", "h_target")},
               geometry=g, states=[])
    rb_list = [P.CUP_RIM_OD_RANGE[0] / 2, P.CUP_RIM_OD / 2, P.CUP_RIM_OD_RANGE[1] / 2]
    for t in times:
        st = dict(time=t)
        if t <= 1.0 + 1e-9:
            st["state"], st["P_N"] = "L1-peak-lift", 0.0
        elif t <= 2.0 + 1e-9:
            st["state"], st["P_N"] = "L1-detent-rest", 0.0
        else:
            st["state"], st["P_N"] = "L2-pull", meta["P_ref_N"] * (t - 2.0)
        R = rf[t]
        fr = 0.0
        for row in R:
            n = str(int(row[0]))
            x, y, _ = meta["band_xyz"][n]
            er = np.array([x, y]) / math.hypot(x, y) if meta["variant"] == "curved" else np.array([1.0, 0.0])
            fr += -float(row[1:3] @ er)
        st["F_radial_inward_N"] = fr
        st["F_root_total_N"] = rroot[t][0][:3].tolist() if t in rroot else None
        U = uedge[t]
        r_edge = [radial(meta, _xyz_from_r(meta, int(r[0]), "edge"), r[1:4]) for r in U]
        st["hook_edge_r_max"] = float(max(r_edge))
        st["hook_edge_r_mean"] = float(np.mean(r_edge))
        st["hook_edge_uz_mean"] = float(np.mean(U[:, 3]))
        Ub = ubot[t]
        r_bot = [radial(meta, _xyz_from_r(meta, int(r[0]), "bot"), r[1:4]) for r in Ub]
        st["hook_bot_r_mean"] = float(np.mean(r_bot))
        for rb in rb_list:
            st[f"engagement_min_mm_rim{2 * rb:.0f}"] = rb - st["hook_edge_r_max"]
            st[f"engagement_mean_mm_rim{2 * rb:.0f}"] = rb - st["hook_edge_r_mean"]
        # penetration check of the band into the lobe (only meaningful for bc=line)
        lift = g["lift_peak"] if t <= 1.0 + 1e-9 else g["lift_rest"]
        lobe_r = g["Ro"] - lift
        ub = uband[t]
        rmin = min(radial(meta, meta["bandfull_xyz"][str(int(r[0]))], r[1:4]) for r in ub)
        st["band_r_min"] = rmin
        st["band_penetration_mm"] = max(0.0, lobe_r - rmin)
        nip = 8 * meta["n_elems"]
        if not (t in S and t in E and len(S[t]) == nip and len(E[t]) == nip and S[t].shape[1] == 8 and E[t].shape[1] == 8):
            continue  # incomplete output block (run killed/diverged while writing) - state dropped
        st.update(strain_metrics(S[t], E[t], meta, g["z_root"]))
        out["states"].append(st)
    return out


_cache = {}


def _mesh(job):
    if job not in _cache:
        nodes, elems = {}, []
        mode, pend = None, []
        with open(os.path.join(SCR, job, job + ".inp")) as f:
            for line in f:
                if line.startswith("*"):
                    u = line.upper()
                    mode = "N" if u.startswith("*NODE") and not (u.startswith("*NODE PRINT") or u.startswith("*NODE FILE")) else (
                        "E" if u.startswith("*ELEMENT") else None)
                    continue
                if mode == "N":
                    v = line.split(",")
                    nodes[int(v[0])] = (float(v[1]), float(v[2]), float(v[3]))
                elif mode == "E":
                    pend += [int(x) for x in line.strip().strip(",").split(",") if x.strip()]
                    if len(pend) == 21:
                        elems.append(pend[1:])
                        pend = []
        _cache[job] = (nodes, elems)
    return _cache[job]


def _xyz_from_r(meta, nid, which):
    return _mesh(meta["job"])[0][nid]


def frd_first_block(job, name="STRESS"):
    """nodal values of the first <name> block in the .frd (= step-1 end)."""
    vals = {}
    on = False
    with open(os.path.join(SCR, job, job + ".frd")) as f:
        for line in f:
            if line.startswith(" -4") and name in line:
                on = True
                continue
            if on:
                if line.startswith(" -3"):
                    break
                if line.startswith(" -1"):
                    n = int(line[3:13])
                    vals[n] = [float(line[13 + 12 * k:25 + 12 * k]) for k in range(6)]
    return vals


def interp_cross(Ps, vals, limit, rising=True):
    """first load at which vals crosses limit (linear interpolation)."""
    for i in range(len(Ps)):
        hit = vals[i] >= limit if rising else vals[i] <= limit
        if hit:
            if i == 0:
                return 0.0
            p0, p1, v0, v1 = Ps[i - 1], Ps[i], vals[i - 1], vals[i]
            return p0 + (limit - v0) * (p1 - p0) / (v1 - v0)
    return None


def main():
    os.makedirs(EVD, exist_ok=True)
    jobs = [os.path.basename(p) for p in sorted(glob.glob(os.path.join(SCR, "*-*_*_m*"))) if
            os.path.exists(os.path.join(p, os.path.basename(p) + ".dat"))]
    rows, results = [], {}
    runlog = {}
    if os.path.exists(os.path.join(EVD, "run_log.csv")):
        for r in csv.DictReader(open(os.path.join(EVD, "run_log.csv"))):
            runlog[r["job"]] = r
    # completed runs; v2.x also keeps runs that diverged late in step 3 (partial L2, labelled)
    jobs = [j for j in jobs if runlog.get(j, {}).get("exit_code") == "0" or
            (V2 and runlog.get(j, {}).get("exit_code") not in (None, "") and j.startswith(PREFIX))]
    jobs = [j for j in jobs if (j.startswith(PREFIX) if V2 else not j.startswith("v2"))]
    for job in jobs:
        res = analyse(job)
        try:
            fv = frd_first_block(job)
            szz_frd = max(v[2] for v in fv.values())
            s1 = res["states"][0]
            res["extrapolation_check"] = dict(szz_max_frd_nodal_avg=szz_frd, szz_max_extrap_corner=s1.get("szz_max_all"),
                                              note="step-1 end; frd values are nodal-averaged by ccx")
        except Exception as ex:  # noqa: BLE001
            res["extrapolation_check"] = dict(error=str(ex))
        results[job] = res
        json.dump(res, open(os.path.join(EVD, f"extract_{job}.json"), "w"), indent=1)
    lift_tan = P.CAM_LIFT / (P.RING_LOBE_R * math.radians(P.CAM_RAMP_DEG))
    lift_tan_twist = P.CAM_LIFT / (P.RING_LOBE_R * math.radians(P.CAM_TWIST_DEG))

    def add(case, m, metric, value, unit, status, notes):
        rows.append(dict(case_id=case, material=m["material"], temperature_c=m["temperature_c"],
                         mesh_level=m["mesh_level"], metric=metric,
                         value=("" if value is None else (f"{value:.6g}" if isinstance(value, float) else value)),
                         unit=unit, status=status, notes=notes))

    for job, res in results.items():
        m, g = res["meta"], res["geometry"]
        mat = MATERIALS[m["material"]]
        ratio = mat["ratio"][m["temperature_c"]]
        eps_y = mat["eps_y"]
        sz = mat["sz22"] * ratio
        ez_allow = sz / m["E"]
        lab = f"sim {m['variant']}/{m['bc']} C3D20R NLGEOM h={m['h_target']}mm n_el={m['n_elems']}; E={m['E']:.0f} MPa ({m['E_status']})"
        rl = runlog.get(job, {})
        add(job, m, "ccx_exit_code", rl.get("exit_code", ""), "-", "not_applicable", f"wall {rl.get('wall_s','')}, maxRSS {rl.get('max_rss_kb','')} kB")
        sts = {s["state"]: s for s in res["states"] if s["state"] != "L2-pull"}
        pull = [s for s in res["states"] if s["state"] == "L2-pull"]
        for tag in ("L1-peak-lift", "L1-detent-rest"):
            s = sts.get(tag)
            if not s:
                continue
            c = f"{job}:{tag}"
            add(c, m, "F_radial_per_finger", s["F_radial_inward_N"], "N", "not_applicable", lab)
            add(c, m, "eps1_max_all", s.get("eps1_max_all"), "-", "not_applicable", lab + "; includes clamp-edge singular zone")
            add(c, m, "eps1_max_offclamp", s.get("eps1_max_offclamp"), "-",
                "fail" if s.get("eps1_max_offclamp", 0) >= eps_y else "inconclusive",
                lab + f"; excl. {CLAMP_EXCL} mm at clamp; vs in-plane yield strain {eps_y} (published, screening only)")
            add(c, m, "ezz_max_offclamp", s.get("ezz_max_offclamp"), "-",
                "fail" if s.get("ezz_max_offclamp", 0) >= ez_allow else "inconclusive",
                lab + f"; across layer lines; vs z-allowable strain {ez_allow:.4f} = sz/E (sz={sz:.1f} MPa, kz={mat['kz']:.2f})")
            add(c, m, "szz_max_offclamp", s.get("szz_max_offclamp"), "MPa",
                "fail" if s.get("szz_max_offclamp", 0) >= sz else "inconclusive", lab + f"; vs interlayer strength {sz:.1f} MPa")
            add(c, m, "ezz_root_beamfit", s.get("ezz_root_beamfit"), "-",
                "fail" if s.get("ezz_root_beamfit", 0) >= ez_allow else "inconclusive",
                lab + f"; linear fit of max ezz over z in [root-4,root-1] evaluated at root; vs z-allowable {ez_allow:.4f}")
            add(c, m, "eps1_root_beamfit", s.get("eps1_root_beamfit"), "-",
                "fail" if s.get("eps1_root_beamfit", 0) >= eps_y else "inconclusive", lab + f"; vs in-plane yield strain {eps_y}")
            add(c, m, "eps1_max_hookzone", s.get("eps1_max_hookzone"), "-", "not_applicable", lab + "; z below cam band top")
            add(c, m, "eps1_max_ip_unextrapolated", s.get("eps1_max_ip_all"), "-", "not_applicable", lab + "; raw Gauss-point peak")
            gap0 = P.HOOK_TOP_Z - (-P.CUP_BEAD_H)
            add(c, m, "hook_top_rise_uz", s["hook_edge_uz_mean"], "mm",
                "fail" if s["hook_edge_uz_mean"] > -gap0 else "inconclusive",
                lab + f"; +z rise of hook-top inner edge; design axial gap hook top to assumed bead underside = {-gap0:.2f} mm (rise > gap => hook pushes into bead / lock blocked)")
            add(c, m, "vonmises_max_offclamp", s.get("vm_max_offclamp"), "MPa", "not_applicable", lab)
            add(c, m, "vonmises_max_all", s.get("vm_max_all"), "MPa", "not_applicable", lab + "; clamp singular")
            add(c, m, "hook_edge_r_max", s["hook_edge_r_max"], "mm", "not_applicable", lab + "; radius of hook-top inner edge")
            for k in ("89", "90", "91"):
                v = s[f"engagement_min_mm_rim{k}"]
                add(c, m, f"engagement_min_rimOD{k}", v, "mm",
                    "fail" if v < 0.5 else "inconclusive", lab + "; bead OD radius - hook inner edge radius; brief criterion 0.5 mm; rim OD assumed")
            add(c, m, "band_penetration_into_lobe", s["band_penetration_mm"], "mm", "not_applicable", lab + "; >0 means bc not self-consistent")
            if tag == "L1-peak-lift":
                F = s["F_radial_inward_N"]
                N = P.FINGER_N
                Rm_ = P.RING_LOBE_R / 1000.0
                for mu in MU:
                    T = N * F * (mu + lift_tan) * Rm_
                    add(c, m, f"ring_torque_lock_mu{mu}", T, "N*m", "not_applicable",
                        f"analytical from sim F: T=N*F*(mu+tan a)*R, tan a={lift_tan:.3f} (lift over CAM_RAMP_DEG at R={P.RING_LOBE_R}); mu assumed")
                    T2 = N * F * (mu + lift_tan_twist) * Rm_
                    add(c, m, f"ring_torque_lock_twistramp_mu{mu}", T2, "N*m", "not_applicable",
                        f"analytical; brief variant: ramp over full CAM_TWIST_DEG, tan a={lift_tan_twist:.3f}")
                hoop = N * F / (2 * math.pi)
                add(c, m, "ring_hoop_tension", hoop, "N", "not_applicable", "analytical: N*F/(2*pi), uniform-load idealisation")
            if tag == "L1-detent-rest":
                F = s["F_radial_inward_N"]
                for mu in MU:
                    add(c, m, f"ring_torque_hold_flat_mu{mu}", P.FINGER_N * F * mu * P.RING_LOBE_R / 1000, "N*m",
                        "not_applicable", "analytical friction-only resistance on lobe flat (detent geometry not included)")
        if pull:
            Ps = [0.0] + [s["P_N"] for s in pull]
            rest = sts["L1-detent-rest"]
            ser = lambda k: [rest[k]] + [s[k] for s in pull]  # noqa: E731
            c = f"{job}:L2"
            crit = {}
            crit["eps1_offclamp>=eps_y"] = interp_cross(Ps, ser("eps1_max_offclamp"), eps_y)
            crit["ezz_offclamp>=ez_allow"] = interp_cross(Ps, ser("ezz_max_offclamp"), ez_allow)
            crit["eps1_all>=eps_y"] = interp_cross(Ps, ser("eps1_max_all"), eps_y)
            crit["ezz_root_beamfit>=ez_allow"] = interp_cross(Ps, ser("ezz_root_beamfit"), ez_allow)
            crit["eps1_hookzone>=eps_y"] = interp_cross(Ps, ser("eps1_max_hookzone"), eps_y)
            crit["eps1_hookzone>=ez_allow"] = interp_cross(Ps, ser("eps1_max_hookzone"), ez_allow)
            for k in ("89", "90", "91"):
                crit[f"engagement_rim{k}<0.5"] = interp_cross(Ps, ser(f"engagement_min_mm_rim{k}"), 0.5, rising=False)
                crit[f"engagement_rim{k}<0"] = interp_cross(Ps, ser(f"engagement_min_mm_rim{k}"), 0.0, rising=False)
            crit["band_reaction<=0 (finger leaves lobe)"] = interp_cross(Ps, ser("F_radial_inward_N"), 0.0, rising=False)
            for k, v in crit.items():
                rc_ = runlog.get(job, {}).get("exit_code", "")
                note = lab + f"; reference load ramp 0..{m['P_ref_N']} N/finger; bead load downward on hook top strip {g['strip_w']:.2f} mm"
                if len(Ps) <= 2:
                    note += "; WARNING: only P=0 and P_ref were written to the .dat (ccx FILE FREQUENCY applies to prints), so this crossing is a 2-point linear interpolation; W3b incremental re-run showed this is UNCONSERVATIVE (root strain is strongly nonlinear in P)"
                if rc_ != "0":
                    note += f"; PARTIAL: ccx rc={rc_} (diverged with fixed increments), last converged P={Ps[-1]:.0f} N"
                if v is None:
                    add(c, m, f"P_crit[{k}]", f">{Ps[-1]:.0f}", "N/finger", "inconclusive", note + "; not reached")
                else:
                    add(c, m, f"P_crit[{k}]", v, "N/finger", "not_applicable", note)
                    add(c, m, f"lid_retention_total[{k}]", v * P.FINGER_N, "N", "not_applicable",
                        note + f"; x{P.FINGER_N} fingers; paper bead strength NOT modelled (likely governs)")
            res["L2_crit"] = crit
            with open(os.path.join(EVD, f"L2curve_{job}.csv"), "w", newline="") as f:
                w = csv.writer(f)
                keys = ["F_radial_inward_N", "eps1_max_offclamp", "eps1_max_all", "ezz_max_offclamp", "ezz_root_beamfit", "eps1_max_hookzone",
                        "szz_max_offclamp", "vm_max_offclamp", "engagement_min_mm_rim89", "engagement_min_mm_rim90",
                        "engagement_min_mm_rim91", "hook_edge_uz_mean"]
                w.writerow(["P_N_per_finger"] + keys)
                for i, p in enumerate(Ps):
                    w.writerow([p] + [ser(k)[i] for k in keys])
    # ---------------------------------------------------------- analytical rows
    a = (P.DECK_Z - P.DECK_T) - P.RING_BOTTOM_Z
    t, w = P.FINGER_T, P.FINGER_W
    I = w * t ** 3 / 12
    for mat_name, mat in MATERIALS.items():
        for T, ratio in mat["ratio"].items():
            Em = mat["E22"] * ratio
            mm = dict(material=mat_name, temperature_c=T, mesh_level="analytical")
            for lift, tag in ((P.CAM_LIFT, "peak"), (P.CAM_LIFT - P.CAM_DETENT_DEPTH, "rest")):
                F = 3 * Em * I * lift / a ** 3
                eps = 3 * t * lift / (2 * a ** 2)
                add(f"EB-cantilever-{tag}", mm, "F_radial_per_finger", F, "N", "not_applicable",
                    f"analytical F=3EI d/a^3, a={a} mm (root to band bottom line), I={I:.3f} mm^4, d={lift}")
                add(f"EB-cantilever-{tag}", mm, "root_strain", eps, "-", "not_applicable", "analytical 3 t d/(2 a^2)")
            # L3 deck plate, clamped circular plate, small deflection
            # deck span: clamped at the inner face of the v1 seal-skirt root
            r_plug_in = P.SEAL_SKIRT_ROOT_R - P.SEAL_SKIRT_T
            D = Em * P.DECK_T ** 3 / (12 * (1 - mat["nu"] ** 2))
            for q_kpa in (2.0, 20.0):
                q = q_kpa / 1000.0
                w0 = q * r_plug_in ** 4 / (64 * D)
                sig = 3 * q * r_plug_in ** 2 / (4 * P.DECK_T ** 2)
                note = (f"analytical clamped circular plate a={r_plug_in:.1f} mm t={P.DECK_T} mm, uniform +-{q_kpa} kPa; "
                        f"holes/shutter ignored; small-deflection theory" + ("; w0>0.5t so membrane stiffening makes this an over-estimate" if w0 > 0.5 * P.DECK_T else ""))
                add(f"L3-deck-{q_kpa:g}kPa", mm, "centre_deflection", w0, "mm", "not_applicable", note)
                add(f"L3-deck-{q_kpa:g}kPa", mm, "edge_bending_stress", sig, "MPa", "not_applicable", note)
    # ---------------------------------------------- design guidance (analytical)
    pe = MATERIALS["PETG"]
    ez = pe["sz22"] / pe["E22"]
    mm = dict(material="PETG", temperature_c=22, mesh_level="analytical")
    z_root = P.DECK_Z - P.DECK_T
    need = P.HOOK_INNER_R_REST - (P.CUP_RIM_OD_RANGE[0] / 2 - 0.5)
    add("guide-hook-travel", mm, "hook_travel_needed_rim89_0.5mm", need, "mm", "not_applicable",
        "analytical: HOOK_INNER_R_REST - (min assumed rim radius - 0.5 mm engagement)")
    for a_, lab_ in ((z_root - P.HOOK_TOP_Z, "contact at hook top"), (z_root - P.RING_BOTTOM_Z, "contact at band bottom line")):
        for tt in (0.8, 1.0, 1.2, 1.4):
            d_allow = 2 * ez * a_ ** 2 / (3 * tt)
            add("guide-allowable-deflection", mm, f"d_allow_t{tt}_a{a_:.1f}", d_allow, "mm", "not_applicable",
                f"analytical EB: deflection at {lab_} giving root strain = z-allowable {ez:.4f} (PETG 22C, interlayer 18 MPa / 1500 MPa)")
    base = [r for r in results.values() if r["meta"]["material"] == "PETG" and r["meta"]["temperature_c"] == 22
            and r["meta"]["variant"] == "curved" and r["meta"]["bc"] == "line" and r["meta"]["P_ref_N"] == PREF_MAIN]
    if base:
        b = max(base, key=lambda r: r["meta"]["mesh_level"])
        s0 = [s for s in b["states"] if s["state"] == "L1-detent-rest"][0]
        mb = dict(material="PETG", temperature_c=22, mesh_level=f"scaled-from-m{b['meta']['mesh_level']}")
        for dt in (-0.2, 0.2):
            tt = P.FINGER_T + dt
            add(f"print-err-t{dt:+.1f}", mb, "F_radial_rest", s0["F_radial_inward_N"] * (tt / P.FINGER_T) ** 3, "N", "not_applicable",
                "analytical scaling F~t^3 of simulated detent-rest force (thickness error)")
            add(f"print-err-t{dt:+.1f}", mb, "ezz_root_rest", s0["ezz_root_beamfit"] * tt / P.FINGER_T, "-",
                "fail" if s0["ezz_root_beamfit"] * tt / P.FINGER_T >= ez else "inconclusive", "analytical scaling eps~t")
            ratio_h = (P.HOOK_INNER_R_REST - s0["hook_edge_r_max"]) / (P.CAM_LIFT - P.CAM_DETENT_DEPTH)
            for k, rb in (("89", 44.5), ("90", 45.0), ("91", 45.5)):
                # lobe/finger radial error dr: lift changes by -dr... worst case: hook rest radius +0.2 and lift -0.2
                e = rb - (P.HOOK_INNER_R_REST + 0.2 - (P.CAM_LIFT - P.CAM_DETENT_DEPTH - 0.2) * ratio_h) if dt > 0 else \
                    rb - (P.HOOK_INNER_R_REST - 0.2 - (P.CAM_LIFT - P.CAM_DETENT_DEPTH + 0.2) * ratio_h)
                add(f"print-err-radial{dt:+.1f}", mb, f"engagement_rest_rimOD{k}", e, "mm",
                    "fail" if e < 0.5 else "inconclusive",
                    f"analytical: hook rest radius {'+' if dt > 0 else '-'}0.2 and lift {'-' if dt > 0 else '+'}0.2 (stacked), hook/lift ratio {ratio_h:.3f} from sim")
    # merge: keep rows of other revisions (pre-W3b rows had no revision column = v1.3)
    fields = ["revision", "case_id", "material", "temperature_c", "mesh_level", "metric", "value", "unit", "status", "notes"]
    old = []
    sp = os.path.join(EVD, "summary.csv")
    if os.path.exists(sp):
        for r in csv.DictReader(open(sp, newline="")):
            if not r.get("revision"):
                r["revision"] = "v1.3"
            if r["revision"] != REV:
                old.append({k: r.get(k, "") for k in fields})
    for r in rows:
        r["revision"] = REV
    with open(sp, "w", newline="") as f:
        wr = csv.DictWriter(f, fieldnames=fields)
        wr.writeheader()
        wr.writerows(old + rows)
    json.dump({j: r.get("L2_crit") for j, r in results.items()}, open(os.path.join(EVD, f"L2_criteria{SUF}.json"), "w"), indent=1)
    # mesh convergence table
    with open(os.path.join(EVD, f"mesh_convergence{SUF}.csv"), "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["series", "metric", "state", "m1", "m2", "m3", "change_last_two_pct"])
        for ser_name in ("curved-line", "curved-band"):
            lv = {r["meta"]["mesh_level"]: r for r in results.values()
                  if r["meta"]["material"] == "PETG" and r["meta"]["temperature_c"] == 22 and r["meta"]["P_ref_N"] == PREF_MAIN
                  and f"{r['meta']['variant']}-{r['meta']['bc']}" == ser_name}
            for state, Pq in (("L1-peak-lift", 0), ("L1-detent-rest", 0), ("L2-pull", 60.0)) + ((("L2-pull", PREF_MAIN),) if V2 else ()):
                for k in ("F_radial_inward_N", "ezz_root_beamfit", "eps1_max_offclamp", "eps1_max_all", "eps1_max_hookzone",
                          "szz_max_offclamp", "engagement_min_mm_rim90", "hook_edge_uz_mean"):
                    vals = []
                    for L_ in (1, 2, 3):
                        if L_ not in lv:
                            vals.append("")
                            continue
                        st = [s for s in lv[L_]["states"] if s["state"] == state and abs(s["P_N"] - Pq) < 1e-3]
                        vals.append(st[0].get(k, "") if st else "")
                    nums = [v for v in vals if v != ""]
                    ch = 100 * (nums[-1] - nums[-2]) / abs(nums[-2]) if len(nums) >= 2 and nums[-2] else ""
                    w.writerow([ser_name, k, f"{state}@P={Pq}"] + [f"{v:.6g}" if v != "" else "" for v in vals] +
                               [f"{ch:.2f}" if ch != "" else ""])
    import hashlib
    h = hashlib.sha256(open(os.path.join(RR, "design", "params.py"), "rb").read()).hexdigest()
    pu = os.path.join(EVD, "params_used.txt")
    lines = open(pu).read().splitlines() if (os.path.exists(pu) and V2) else []
    lines = [ln if ln.startswith("[revision") else "[revision v1.3] " + ln for ln in lines if ln.strip()]
    lines = [ln for ln in lines if not ln.startswith(f"[revision {REV}]")]
    lines += [f"[revision {REV}] params.py sha256 at extract time: {h}", f"[revision {REV}] REVISION: {P.REVISION}"]
    with open(pu, "w") as f:
        f.write(chr(10).join(lines) + chr(10))
    plots(results)
    print(f"wrote {len(rows)} rows for {len(results)} jobs")


def plots(results):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    # L2 curves for PETG22 m3 line
    for job in [j for j in results if j.startswith("curved-line_PETG22")]:
        pass
    fig, ax = plt.subplots(1, 2, figsize=(11, 4.2))
    for job, res in results.items():
        if not (res["meta"]["material"] == "PETG" and res["meta"]["temperature_c"] == 22):
            continue
        st = [s for s in res["states"] if s["state"] != "L2-pull"][-1:] + [s for s in res["states"] if s["state"] == "L2-pull"]
        Ps = [s["P_N"] for s in st]
        ax[0].plot(Ps, [100 * s["eps1_max_offclamp"] for s in st], label=job)
        ax[1].plot(Ps, [s["engagement_min_mm_rim90"] for s in st], label=job)
    mat = MATERIALS["PETG"]
    ax[0].axhline(100 * mat["eps_y"], ls="--", c="k", lw=0.8)
    ax[0].axhline(100 * mat["sz22"] / mat["E22"], ls=":", c="r", lw=0.8)
    ax[0].set_xlabel("pull-off load per finger P (N)")
    ax[0].set_ylabel("max principal strain off-clamp (%)")
    ax[0].set_title("L2 PETG 22C: dashed in-plane yield, dotted z-allowable")
    ax[1].axhline(0.5, ls="--", c="k", lw=0.8)
    ax[1].set_xlabel("pull-off load per finger P (N)")
    ax[1].set_ylabel("hook engagement under bead, rim OD 90 (mm)")
    ax[1].set_title("L2 engagement (assumed rim OD 90 mm)")
    for a_ in ax:
        a_.grid(alpha=0.3)
        a_.legend(fontsize=6)
    fig.tight_layout()
    fig.savefig(os.path.join(EVD, f"L2_PETG22_curves{SUF}.png"), dpi=120)
    plt.close(fig)
    # force vs temperature
    fig, ax = plt.subplots(figsize=(6, 4))
    for mat in ("PETG", "PP"):
        pts = sorted((r["meta"]["temperature_c"], [s for s in r["states"] if s["state"] == "L1-peak-lift"][0]["F_radial_inward_N"])
                     for r in results.values() if r["meta"]["material"] == mat and r["meta"]["mesh_level"] == 2
                     and r["meta"]["variant"] == "curved" and r["meta"]["bc"] == "line" and r["meta"]["P_ref_N"] == PREF_MAIN)
        if pts:
            ax.plot(*zip(*pts), "o-", label=f"{mat} (E ratios at >22C assumed)")
    ax.set_xlabel("temperature (C)")
    ax.set_ylabel("cam radial force per finger at peak lift (N), mesh m2")
    ax.grid(alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(os.path.join(EVD, f"L1_force_vs_T{SUF}.png"), dpi=120)
    plt.close(fig)


if __name__ == "__main__":
    main()
