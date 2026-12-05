#!/usr/bin/env python3
"""W3 FEA deck builder: one CL-1 retention finger (CalculiX, C3D20R hexes).

Geometry is imported from RR/design/params.py (REVISION v1: 12 fingers,
8.0 x 1.2 mm, rooted under the deck at z = DECK_Z - DECK_T, foot at
FINGER_BOTTOM_Z, hook top at HOOK_TOP_Z, cam band RING_BOTTOM_Z..CAM_BAND_TOP_Z,
lobe radius RING_LOBE_R = FINGER_OUTER_R - CAM_LIFT).

Model idealisation (stated, see W3-report.md):
  * Finger printed straight (params FINGER_FREE_FLARE = 0) and stress-free.
  * Root fully clamped at the deck underside; deck compliance neglected.
  * Hook full finger width, rectangular (no fillet/draft); ring-retention bump
    modelled as a rectangle RING_BUMP_OUT x RING_BUMP_H (CAD uses a chamfer).
  * Cam lobe = rigid vertical cylinder at RING_LOBE_R, frictionless.
      bc='line': u_r = -lift on the bottom edge line of the band
                 (z = RING_BOTTOM_Z): where a straight vertical lobe face
                 first/only touches a cantilever (checked for penetration).
      bc='band': u_r = -lift on the whole band face (upper bound; forces the
                 band to translate without rotating).
  * Steps: 1 = ramp to peak lift CAM_LIFT (lobe edge),
           2 = settle into detent (lift CAM_LIFT - CAM_DETENT_DEPTH),
           3 = pull-off while locked: uniform pressure on the hook upper face
               over the strip covered by the assumed bead, acting DOWNWARD on
               the hook (bead reaction in the lid frame), ramped to P_REF.
    All steps NLGEOM.  Linear-elastic isotropic material (screening).
  * Paper bead and its crushing/compliance are NOT modelled.
"""
import argparse
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
RR = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(RR, "design"))
import params as P  # noqa: E402

MATERIALS = {
    "PETG": {
        "nu": 0.38, "nu_status": "assumed",
        "E22": 1500.0, "E22_src": "Prusament PETG TDS v1.1 (2022-02): printed horizontal tensile modulus 1.5+-0.1 GPa, ISO 527-1 (published; Z-direction modulus not published -> assumed equal)",
        "sy22": 47.0, "sy22_src": "Prusament PETG TDS: printed horizontal tensile yield 47+-2 MPa (published)",
        "eps_y": 0.051, "eps_y_src": "Prusament PETG TDS: elongation at yield 5.1 % printed (published, in-plane)",
        "sz22": 18.0, "sz22_src": "Prusament PETG TDS: interlayer adhesion 18+-4 MPa, Prusa in-house method (published)",
        "kz": 18.0 / 47.0, "kz_src": "interlayer adhesion / horizontal yield = 0.38 (derived from the two published values)",
        "ratio": {22: 1.0, 60: 0.80, 75: 0.40},
        "ratio_status": {22: "published", 60: "assumed", 75: "assumed"},
        "ratio_src": "trend only: HDT 68 C at 0.45 and 1.8 MPa (Prusament TDS); DMA Tg(E') 80.7 C, tan-delta rises 70-90 C (Polymers 2024 16(21):3018). Modulus ratios 0.80 @60 C and 0.40 @75 C are ASSUMED.",
    },
    "PP": {
        "nu": 0.42, "nu_status": "assumed",
        "E22": 1300.0, "E22_src": "Schmidt+Bartl PP-H material data sheet: tensile modulus 1300 MPa at 23 C, bulk semi-finished (published; not printed filament)",
        "sy22": 31.0, "sy22_src": "Schmidt+Bartl PP-H: tensile strength at yield 31 MPa (published, bulk)",
        "eps_y": 0.06, "eps_y_src": "MCAM Proteus Homopolymer PP datasheet: tensile strain at yield 6 % (published, bulk)",
        "sz22": 31.0 * 0.5, "sz22_src": "z knock-down 0.5 ASSUMED (no printed-PP interlayer value retrieved)",
        "kz": 0.5, "kz_src": "assumed",
        "ratio": {22: 1.0, 60: 0.55, 90: 0.35},
        "ratio_status": {22: "published", 60: "assumed", 90: "assumed"},
        "ratio_src": "trend only: HDT(1.8 MPa) 65 C (Schmidt+Bartl PP-H), 60 C (MCAM); Tg -18 C. Modulus ratios 0.55 @60 C and 0.35 @90 C are ASSUMED.",
    },
}

H_LEVEL = {1: 0.8, 2: 0.5, 3: 0.32}   # target element edge (mm) per mesh level
P_REF = 60.0  # N per finger, reference pull-off load in step 3 (ramped) - v1.x runs
V2 = str(P.REVISION).startswith("v2")
PREFIX = f"{P.REVISION}_" if V2 else ""   # v2.x job names carry the params revision
P_REF_V2 = 200.0  # v2.x decks: single run per case, pull-off ramped to 200 N in 10 N increments


def eb_ratio(x, a):
    """EB cantilever: deflection at x / deflection at load point a (x<=a)."""
    if x >= a:
        return 1.0 + 1.5 * (x - a) / a  # beyond load point (straight continuation)
    return x * x * (3 * a - x) / (2 * a ** 3)


def geometry(variant, bc):
    Ri, Ro = P.FINGER_INNER_R, P.FINGER_OUTER_R
    Rm = 0.5 * (Ri + Ro)
    z_root = P.DECK_Z - P.DECK_T
    a_line = z_root - P.RING_BOTTOM_Z
    x_hook_top = z_root - P.HOOK_TOP_Z
    ratio_top = eb_ratio(x_hook_top, a_line) if bc == "line" else 1.0
    lift_rest = P.CAM_LIFT - P.CAM_DETENT_DEPTH
    r_bead = P.CUP_RIM_OD / 2
    # EB estimate of locked inner edge of hook top face (model frame; flare = 0)
    r_edge_locked_est = P.HOOK_INNER_R_REST - lift_rest * ratio_top
    e_est = r_bead - r_edge_locked_est
    # loaded strip in undeformed coords: from hook inner edge outward by e_est
    strip_w = max(min(e_est, P.HOOK_DEPTH - 0.1), 0.2)
    r_strip = P.HOOK_INNER_R_REST + strip_w
    return dict(variant=variant, bc=bc, Ri=Ri, Ro=Ro, Rm=Rm, width=P.FINGER_W,
                t=P.FINGER_T, z_root=z_root, z_foot=P.FINGER_BOTTOM_Z,
                L=P.FINGER_LEN, z_band_bot=P.RING_BOTTOM_Z, z_band_top=P.CAM_BAND_TOP_Z,
                z_hook_top=P.HOOK_TOP_Z, z_hook_bot=P.HOOK_TOP_Z - P.HOOK_H,
                r_hook=P.HOOK_INNER_R_REST, r_strip=r_strip, strip_w=strip_w,
                r_bump=Ro + P.RING_BUMP_OUT, z_bump_top=P.FINGER_BOTTOM_Z + P.RING_BUMP_H,
                r_bead=r_bead, lift_peak=P.CAM_LIFT, lift_rest=lift_rest,
                lobe_r=P.RING_LOBE_R, a_line=a_line, eb_ratio_hook_top=ratio_top,
                engagement_est_mm=e_est,
                sagitta=Rm * (1 - math.cos(0.5 * P.FINGER_W / Rm)),
                v0_brief_width_formula="not applicable: params v1 sets FINGER_W directly")


def spacing(breaks, h, nmin=1):
    pts = [breaks[0]]
    seg_of_cell, bidx = [], [0]
    for s, (a, b) in enumerate(zip(breaks[:-1], breaks[1:])):
        n = max(nmin, int(round((b - a) / h)))
        for c in range(n):
            pts.append(a + (b - a) * (c + 0.5) / n)
            pts.append(a + (b - a) * (c + 1.0) / n)
            seg_of_cell.append(s)
        bidx.append(len(pts) - 1)
    return pts, seg_of_cell, bidx


def build(variant, bc, mat, temp, level, outdir, pref=P_REF):
    g = geometry(variant, bc)
    h = H_LEVEL[level]
    rb = [g["r_hook"], g["r_strip"], g["Ri"], g["Ro"], g["r_bump"]]
    rr, rseg, ridx = spacing(rb[:3], h)            # hook strip + hook rest
    rr2, rseg2, ridx2 = spacing(rb[2:4], h, nmin=2)  # finger body
    rr3, rseg3, ridx3 = spacing(rb[3:], h)          # bump
    rr = rr + rr2[1:] + rr3[1:]
    rseg = rseg + [2] * len(rseg2) + [3] * len(rseg3)
    I_Ri = ridx[-1]
    I_Ro = I_Ri + ridx2[-1]
    ss, _, _ = spacing([-g["width"] / 2, g["width"] / 2], 1.5 * h, nmin=4)
    zb = [g["z_foot"], g["z_bump_top"], g["z_hook_bot"], g["z_hook_top"], g["z_band_top"], g["z_root"]]
    assert all(b > a for a, b in zip(zb[:-1], zb[1:])), zb
    assert abs(g["z_bump_top"] - g["z_band_bot"]) < 1e-9
    zz, zseg, zidx = spacing(zb, h)
    nI, nJ, nK = len(rr), len(ss), len(zz)
    ncr, ncs, ncz = (nI - 1) // 2, (nJ - 1) // 2, (nK - 1) // 2

    def cell_on(ci, ck):
        if rseg[ci] == 2:
            return True
        if rseg[ci] in (0, 1):
            return zseg[ck] == 2
        return zseg[ck] == 0  # bump

    def coord(I, J, K):
        r, s, z = rr[I], ss[J], zz[K]
        if variant == "curved":
            th = s / g["Rm"]
            return r * math.cos(th), r * math.sin(th), z
        return r, s, z

    loc = [(0, 0, 0), (2, 0, 0), (2, 2, 0), (0, 2, 0), (0, 0, 2), (2, 0, 2), (2, 2, 2), (0, 2, 2),
           (1, 0, 0), (2, 1, 0), (1, 2, 0), (0, 1, 0), (1, 0, 2), (2, 1, 2), (1, 2, 2), (0, 1, 2),
           (0, 0, 1), (2, 0, 1), (2, 2, 1), (0, 2, 1)]
    nid, elems, hooktop = {}, [], []
    for ck in range(ncz):
        for cj in range(ncs):
            for ci in range(ncr):
                if not cell_on(ci, ck):
                    continue
                conn = []
                for (a, b, c) in loc:
                    key = (2 * ci + a, 2 * cj + b, 2 * ck + c)
                    if key not in nid:
                        nid[key] = len(nid) + 1
                    conn.append(nid[key])
                elems.append(conn)
                if rseg[ci] == 0 and zseg[ck] == 2 and zseg[ck + 1] == 3:
                    hooktop.append(len(elems))
    K_root, K_band_bot, K_band_top = nK - 1, zidx[1], zidx[4]
    K_hook_top, K_hook_bot = zidx[3], zidx[2]
    root = [n for (I, J, K), n in nid.items() if K == K_root]
    bandline = [n for (I, J, K), n in nid.items() if I == I_Ro and K == K_band_bot]
    bandfull = [n for (I, J, K), n in nid.items() if I == I_Ro and K_band_bot <= K <= K_band_top]
    band = bandline if bc == "line" else bandfull
    hookedge = [n for (I, J, K), n in nid.items() if I == 0 and K == K_hook_top]
    hookbot = [n for (I, J, K), n in nid.items() if I == 0 and K == K_hook_bot]
    coords = {n: coord(*key) for key, n in nid.items()}

    E = MATERIALS[mat]["E22"] * MATERIALS[mat]["ratio"][temp]
    nu = MATERIALS[mat]["nu"]
    if variant == "curved":
        phi = g["width"] / g["Rm"]
        area = 0.5 * phi * (g["r_strip"] ** 2 - g["r_hook"] ** 2)
    else:
        area = g["width"] * (g["r_strip"] - g["r_hook"])
    pres = pref / area

    if V2:
        job = PREFIX + f"{variant}-{bc}_{mat}{temp}_m{level}" + ("" if pref == P_REF_V2 else f"_P{pref:.0f}")
    else:
        job = f"{variant}-{bc}_{mat}{temp}_m{level}" + ("" if pref == P_REF else f"_P{pref:.0f}")
    os.makedirs(outdir, exist_ok=True)
    L = [f"** W3 CL-1 retention finger (params {P.REVISION}); job {job}; generated by RR/scripts/fea_build.py",
         f"** variant={variant} bc={bc} material={mat} T={temp}C E={E:.1f}MPa nu={nu}", "*NODE"]
    for n in sorted(coords):
        x, y, z = coords[n]
        L.append(f"{n},{x:.7f},{y:.7f},{z:.7f}")
    L.append("*ELEMENT, TYPE=C3D20R, ELSET=EALL")
    for e, conn in enumerate(elems, 1):
        c = [str(v) for v in conn]
        L.append(f"{e}," + ",".join(c[:15]) + ",")
        L.append(",".join(c[15:]))

    def nset(name, ids, kw="NSET"):
        L.append(f"*{kw}, {kw}={name}")
        ids = sorted(ids)
        for i in range(0, len(ids), 12):
            L.append(",".join(str(v) for v in ids[i:i + 12]) + ",")

    nset("ROOT", root)
    nset("BAND", band)
    nset("BANDFULL", bandfull)
    nset("HOOKEDGE", hookedge)
    nset("HOOKBOT", hookbot)
    nset("EHOOKTOP", hooktop, kw="ELSET")
    L += ["*MATERIAL, NAME=M", "*ELASTIC", f"{E:.3f},{nu}",
          "*SOLID SECTION, ELSET=EALL, MATERIAL=M"]
    if variant == "curved":
        L += ["*TRANSFORM, NSET=BANDFULL, TYPE=C", "0.,0.,0.,0.,0.,1."]

    def outputs(freq):
        return [f"*NODE PRINT, NSET=BAND, GLOBAL=YES, FREQUENCY={freq}", "RF",
                f"*NODE PRINT, NSET=ROOT, TOTALS=ONLY, GLOBAL=YES, FREQUENCY={freq}", "RF",
                f"*NODE PRINT, NSET=HOOKEDGE, GLOBAL=YES, FREQUENCY={freq}", "U",
                f"*NODE PRINT, NSET=HOOKBOT, GLOBAL=YES, FREQUENCY={freq}", "U",
                f"*NODE PRINT, NSET=BANDFULL, GLOBAL=YES, FREQUENCY={freq}", "U",
                f"*EL PRINT, ELSET=EALL, FREQUENCY={freq}", "S,E",
                f"*NODE FILE, FREQUENCY={freq}", "U", f"*EL FILE, FREQUENCY={freq}", "S,E"]

    L += ["*STEP, NLGEOM, INC=200", "*STATIC, DIRECT", "0.2, 1.0",
          "*BOUNDARY", "ROOT,1,3,0.", f"BAND,1,1,{-g['lift_peak']:.6f}"] + outputs(5) + ["*END STEP"]
    L += ["*STEP, NLGEOM, INC=200", "*STATIC, DIRECT", "0.5, 1.0",
          "*BOUNDARY", f"BAND,1,1,{-g['lift_rest']:.6f}"] + outputs(2) + ["*END STEP"]
    L += ["*STEP, NLGEOM, INC=200", "*STATIC, DIRECT", "0.05, 1.0",
          "*DLOAD", f"EHOOKTOP,P2,{pres:.6f}"] + outputs(1)[:-4] + \
         ["*NODE FILE, FREQUENCY=%d" % (1 if V2 else 20), "U", "*EL FILE, FREQUENCY=%d" % (1 if V2 else 20), "S,E", "*END STEP"]
    # NOTE (W3b): ccx 2.21 applies the *NODE FILE/*EL FILE FREQUENCY of a step to the
    # .dat prints too, so FREQUENCY=20 left only the final step-3 increment in the .dat
    # (v1.3 and first v2.0 runs: L2 crossings were interpolated between P=0 and P_ref).
    with open(os.path.join(outdir, job + ".inp"), "w", newline="\n") as f:
        f.write("\n".join(L) + "\n")
    cz = {e: sum(coords[n][2] for n in conn[:8]) / 8.0 for e, conn in enumerate(elems, 1)}

    def rad(n):
        x, y, _ = coords[n]
        return math.hypot(x, y) if variant == "curved" else x

    meta = dict(job=job, variant=variant, bc=bc, material=mat, temperature_c=temp,
                mesh_level=level, h_target=h, n_nodes=len(coords), n_elems=len(elems),
                E=E, nu=nu, E_status=MATERIALS[mat]["ratio_status"][temp],
                pressure_MPa=pres, strip_area_mm2=area, P_ref_N=pref, geometry=g,
                params_revision=P.REVISION,
                cam=dict(twist_deg=P.CAM_TWIST_DEG, ramp_deg=P.CAM_RAMP_DEG, lobe_deg=P.CAM_LOBE_DEG,
                         n_fingers=P.FINGER_N, detent=P.CAM_DETENT_DEPTH),
                rim_od_range=list(P.CUP_RIM_OD_RANGE),
                hookedge_r0={str(n): rad(n) for n in hookedge},
                hookbot_r0={str(n): rad(n) for n in hookbot},
                band_xyz={str(n): coords[n] for n in band},
                bandfull_xyz={str(n): coords[n] for n in bandfull},
                elem_cz=cz)
    with open(os.path.join(outdir, job + ".json"), "w") as f:
        json.dump(meta, f)
    return job, meta


def job_list():
    jobs = []
    for lv in (1, 2, 3):
        jobs.append(("curved", "line", "PETG", 22, lv))
    for lv in (2, 3):
        jobs.append(("curved", "band", "PETG", 22, lv))
    jobs.append(("flat", "line", "PETG", 22, 3))
    # material/temperature sweep at mesh level 2 (m2 vs m3 difference quantified
    # on PETG 22 C; level-3 runs take ~4 min each and were dropped for time)
    for mat, temps in (("PETG", (60, 75)), ("PP", (22, 60, 90))):
        for T in temps:
            jobs.append(("curved", "line", mat, T, 2))
    return jobs


def job_list_v2():
    """W3b (params v2.0): order = run order (cheap first, then the two m3 jobs)."""
    jobs = [("curved", "line", "PETG", 22, 2), ("curved", "band", "PETG", 22, 2), ("flat", "line", "PETG", 22, 2)]
    for mat, temps in (("PETG", (60, 75)), ("PP", (22, 60, 90))):
        for T in temps:
            jobs.append(("curved", "line", mat, T, 2))
    jobs += [("curved", "line", "PETG", 22, 3), ("curved", "band", "PETG", 22, 3)]
    return jobs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=os.path.join(RR, "scratch", "fea", "decks"))
    a = ap.parse_args()
    names = []
    if V2:
        todo = [(x, P_REF_V2) for x in job_list_v2()]
        # soft materials: re-run of L2 with a lower ramp (P_REF_V2 runs diverged / lost step-3 output)
        todo += [(("curved", "line", m_, T_, 2), 80.0) for m_, T_ in (("PETG", 75), ("PP", 60), ("PP", 90))]
    else:
        extra = [(("curved", "line", "PETG", 22, lv), 200.0) for lv in (1, 2)]
        todo = [(x, P_REF) for x in job_list()] + extra
    for args, pref in todo:
        j, m = build(*args, outdir=a.out, pref=pref)
        names.append(j)
        print(f"{j}: nodes={m['n_nodes']} elems={m['n_elems']} E={m['E']:.1f} MPa "
              f"p={m['pressure_MPa']:.4f} MPa strip={m['geometry']['strip_w']:.3f} mm")
    g = geometry("curved", "line")
    print(json.dumps({k: (round(v, 4) if isinstance(v, float) else v) for k, v in g.items()}, indent=1))
    with open(os.path.join(a.out, "jobs.txt"), "w", newline="\n") as f:
        f.write("\n".join(names) + "\n")
    os.makedirs(os.path.join(RR, "evidence", "fea"), exist_ok=True)
    with open(os.path.join(RR, "evidence", "fea", "materials.json"), "w") as f:
        json.dump(MATERIALS, f, indent=1, default=str)


if __name__ == "__main__":
    main()
