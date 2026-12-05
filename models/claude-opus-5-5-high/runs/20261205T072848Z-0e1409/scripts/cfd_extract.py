#!/usr/bin/env python3
"""W2: post-process CL-1 2D VoF runs into curated evidence.

Usage: python RR/scripts/cfd_extract.py <tag> [<tag> ...]
Reads RR/scratch/cfd/<tag>/{postProcessing,log.*,case_meta.json}; writes
RR/evidence/cfd/<tag>_timeseries.csv, <tag>.png, <tag>_metrics.json, copies of
key logs, and (re)writes RR/evidence/cfd/summary.csv from all *_metrics.json.

All flow quantities are 2D: per 1 mm slab of depth (OpenFOAM depth 0.001 m).
Faces zones are oriented +y in the lid frame (outward through the deck = out of the cup).
"""
import csv
import glob
import json
import math
import os
import re
import shutil
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
RR = os.path.dirname(HERE)
SCR = os.path.join(RR, "scratch", "cfd")
EV = os.path.join(RR, "evidence", "cfd")
os.makedirs(EV, exist_ok=True)


def load_dat(path):
    rows = []
    with open(path) as f:
        for line in f:
            if line.startswith("#") or not line.strip():
                continue
            rows.append([float(x) for x in line.split()])
    a = np.array(rows)
    # de-duplicate times (keep last)
    _, idx = np.unique(a[:, 0][::-1], return_index=True)
    idx = len(a) - 1 - idx
    return a[np.sort(idx)]


def pp(case_dir, name, fname):
    g = sorted(glob.glob(os.path.join(case_dir, "postProcessing", name, "*", fname)))
    if not g:
        return None
    arrs = [load_dat(p) for p in g]
    a = np.vstack(arrs)
    order = np.argsort(a[:, 0], kind="stable")
    return a[order]


def on(t, a, col):
    return np.interp(t, a[:, 0], a[:, col])


def courant(case_dir):
    co, aco, steps = [], [], 0
    with open(os.path.join(case_dir, "log.foamRun"), errors="replace") as f:
        for line in f:
            if line.startswith("Courant Number"):
                co.append(float(line.split("max:")[1]))
            elif line.startswith("Interface Courant"):
                aco.append(float(line.split("max:")[1]))
            elif line.startswith("Time = "):
                steps += 1
    co = np.array(co[1:] or [0]); aco = np.array(aco[1:] or [0])
    return dict(maxCo_max=float(co.max()), maxCo_p99=float(np.percentile(co, 99)),
                maxAlphaCo_max=float(aco.max()), n_steps=steps)


def header(case_dir):
    out = {}
    with open(os.path.join(case_dir, "log.foamRun"), errors="replace") as f:
        for i, line in enumerate(f):
            if line.startswith("Build"):
                out["build"] = line.split(":", 1)[1].strip()
            if "Version:" in line and "version" not in out:
                out["version"] = line.split("Version:")[1].strip(" |\n")
            if i > 40:
                break
    ex = open(os.path.join(case_dir, "log.exitcodes")).read()
    out["exitcodes"] = ex.strip().replace("\n", "; ")
    m = re.search(r"wall_s (\d+)", ex)
    out["wall_s"] = int(m.group(1)) if m else None
    m = re.search(r"Maximum resident set size \(kbytes\): (\d+)", ex)
    out["peak_rss_MiB_master_mpirun"] = round(int(m.group(1)) / 1024, 1) if m else None
    return out


def process(tag):
    cd = os.path.join(SCR, tag)
    meta = json.load(open(os.path.join(cd, "case_meta.json")))
    cup = pp(cd, "cupVol", "volFieldValue.dat")
    air = pp(cd, "airVol", "volFieldValue.dat")
    atm = pp(cd, "atmQ", "surfaceFieldValue.dat")
    t = cup[:, 0]
    dt = np.diff(t, prepend=t[0])
    V0 = cup[0, 1]
    res = {"t": t, "V_cup": cup[:, 1], "V_airzone": on(t, air, 1)}
    atm_liq = on(t, atm, 1)
    res["Q_atm_liq_out"] = atm_liq
    res["V_atm_out_cum"] = np.cumsum(atm_liq * dt)
    for z in ("spout", "vent"):
        s = pp(cd, z + "Q", "surfaceFieldValue.dat")
        m = pp(cd, z + "Qmag", "surfaceFieldValue.dat")
        if s is None:
            continue
        # columns: t, phi, alphaPhi.water, alphaPhiAir
        liq_s, liq_m = on(t, s, 2), on(t, m, 2)
        air_s, air_m = on(t, s, 3), on(t, m, 3)
        res[z + "_Qliq_out"] = 0.5 * (liq_s + liq_m)      # outward liquid only
        res[z + "_Qliq_ret"] = 0.5 * (liq_m - liq_s)      # liquid returning inward
        res[z + "_Qair_in"] = 0.5 * (air_m - air_s)       # air entering the cup
        res[z + "_Qair_out"] = 0.5 * (air_s + air_m)
        res[z + "_Vliq_out_cum"] = np.cumsum(res[z + "_Qliq_out"] * dt)
        res[z + "_Vliq_net_cum"] = np.cumsum(liq_s * dt)
        res[z + "_Vair_in_cum"] = np.cumsum(res[z + "_Qair_in"] * dt)
    pr = pp(cd, "probes", "p")
    res["p_headspace"] = on(t, pr, 1) if pr is not None else np.zeros_like(t)
    escaped = res["V_airzone"] + res["V_atm_out_cum"]
    res["V_escaped"] = escaped
    err = (V0 - res["V_cup"] - escaped) / V0 * 100.0
    res["massbal_err_pct"] = err
    netzones = sum(res.get(z + "_Vliq_net_cum", 0) for z in ("spout", "vent"))
    res["zone_check_err_pct"] = (V0 - res["V_cup"] - netzones) / V0 * 100.0

    # ---- curated, downsampled time series (every 5 ms)
    tt = np.arange(0, t[-1] + 1e-12, 0.005)
    keys = [k for k in res if k != "t"]
    with open(os.path.join(EV, tag + "_timeseries.csv"), "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["t_s"] + [k + ("_pct" if "err" in k else ("_Pa" if k.startswith("p_") else
                    ("_m3_per_mm" if "V" in k.split("_")[0] or "_V" in k else "_m3s_per_mm")))
                    for k in keys])
        for ti in tt:
            w.writerow(["%.4f" % ti] + ["%.6e" % np.interp(ti, t, res[k]) for k in keys])

    # ---- metrics
    case = meta["case_id"]
    T = float(t[-1])
    M = dict(tag=tag, case_id=case, h_mm=meta["h_mm"], fill=meta["fill"]["fill"], sim_time_s=T,
             V0_m3_per_mm=V0, V0_mL_per_mm=V0 * 1e6,
             massbal_err_pct_final=float(err[-1]), massbal_err_pct_maxabs=float(np.abs(err).max()),
             zone_check_err_pct_final=float(res["zone_check_err_pct"][-1]),
             escaped_mL_per_mm=float(escaped[-1] * 1e6),
             p_headspace_min_Pa=float(res["p_headspace"].min()),
             p_headspace_max_Pa=float(res["p_headspace"].max()))
    M["params_revision"] = meta["geometry_mm"].get("params_revision")
    M["geometry_mm"] = meta["geometry_mm"]
    M.update(courant(cd))
    M.update(header(cd))
    if "spout_Qliq_out" in res:
        q = res["spout_Qliq_out"]
        hold = t >= 2.0
        M["spout_first_liquid_t_s"] = float(t[np.argmax(q > 1e-9)]) if (q > 1e-9).any() else None
        if hold.sum() > 10:
            th, qh = t[hold], q[hold]
            dth = np.diff(th, prepend=th[0])
            mean = float((qh * dth).sum() / max(dth.sum(), 1e-12))
            M["spout_Qliq_out_mean_hold_m3s_per_mm"] = mean
            M["spout_Qliq_out_mean_hold_mLs_per_mm"] = mean * 1e6
            M["spout_Qliq_out_cv_hold"] = float(np.std(qh) / mean) if mean > 0 else None
            # dominant oscillation frequency (resampled 1 kHz)
            tu = np.arange(th[0], th[-1], 1e-3)
            qu = np.interp(tu, th, qh)
            if len(qu) > 64:
                sp = np.abs(np.fft.rfft(qu - qu.mean()))
                fr = np.fft.rfftfreq(len(qu), 1e-3)
                k = 1 + int(np.argmax(sp[1:]))
                M["spout_Q_dominant_freq_Hz"] = float(fr[k])
            M["hold_window_s"] = [float(th[0]), float(th[-1])]
        M["spout_Vliq_out_cum_mL_per_mm"] = float(res["spout_Vliq_out_cum"][-1] * 1e6)
        M["spout_Vair_in_cum_mL_per_mm"] = float(res["spout_Vair_in_cum"][-1] * 1e6)
        M["spout_Qliq_out_peak_mLs_per_mm"] = float(q.max() * 1e6)
    M["vent_Vliq_out_cum_mL_per_mm"] = float(res["vent_Vliq_out_cum"][-1] * 1e6)
    M["vent_Qliq_out_peak_mLs_per_mm"] = float(res["vent_Qliq_out"].max() * 1e6)
    M["vent_Vair_in_cum_mL_per_mm"] = float(res["vent_Vair_in_cum"][-1] * 1e6)
    json.dump(M, open(os.path.join(EV, tag + "_metrics.json"), "w"), indent=1)

    # ---- plot
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    fig, ax = plt.subplots(4, 1, figsize=(8, 10), sharex=True)
    for z, c in (("spout", "C0"), ("vent", "C3")):
        if z + "_Qliq_out" in res:
            ax[0].plot(t, res[z + "_Qliq_out"] * 1e6, c, lw=0.6, label=z + " liquid out")
            ax[1].plot(t, res[z + "_Qair_in"] * 1e6, c, lw=0.6, label=z + " air in")
    ax[0].set_ylabel("mL/s per mm depth"); ax[0].legend(); ax[1].legend()
    ax[1].set_ylabel("mL/s per mm depth")
    ax[2].plot(t, res["p_headspace"], "k", lw=0.6); ax[2].set_ylabel("p headspace probe [Pa]")
    ax[3].plot(t, escaped * 1e6, label="escaped liquid (outside cup)")
    ax[3].plot(t, err, label="mass-balance err %")
    ax[3].set_ylabel("mL per mm / %"); ax[3].legend(); ax[3].set_xlabel("t [s]")
    fig.suptitle("%s (2D, h=%.1f mm, fill %.2f) - simulated screening" % (case, meta["h_mm"], M["fill"]))
    fig.tight_layout(); fig.savefig(os.path.join(EV, tag + ".png"), dpi=80); plt.close(fig)

    # ---- curated logs (head/tail of solver log to keep size small)
    for lg in ("log.checkMesh", "log.blockMesh", "log.createZones", "log.exitcodes", "log.build",
               "log.start", "log.end"):
        p = os.path.join(cd, lg)
        if os.path.exists(p):
            shutil.copy(p, os.path.join(EV, tag + "_" + lg.replace("log.", "") + ".log"))
    lines = open(os.path.join(cd, "log.foamRun"), errors="replace").read().splitlines()
    with open(os.path.join(EV, tag + "_foamRun_headtail.log"), "w") as f:
        f.write("\n".join(lines[:120] + ["... [%d lines omitted] ..." % max(0, len(lines) - 220)] + lines[-100:]))
    return M


def summary():
    rows = []
    for p in sorted(glob.glob(os.path.join(EV, "*_metrics.json"))):
        M = json.load(open(p))
        st = {"drink-30": "DRINK", "drink-45": "DRINK", "drink-60": "DRINK",
              "carry-slosh-x": "CARRY", "tip-over": "CARRY"}.get(M["case_id"], "")
        base = dict(case_id=M["case_id"], operating_state=st, fill_fraction=M["fill"],
                    temperature_c=60, mesh_level="h%.1fmm" % M["h_mm"],
                    sim_time_s="%.3f" % M["sim_time_s"],
                    mass_balance_err_pct="%.4f" % M["massbal_err_pct_final"])
        note = ("simulated 2D planar per 1 mm depth; params.py %s (deck top z=%.1f; lid inner r at seal %.3f); "
                "maxCo %.2f maxAlphaCo %.2f; inconclusive: no contract pass threshold"
                % (M.get("params_revision"), M["geometry_mm"]["yd1"], M["geometry_mm"]["Ri_lid_at_seal"],
                   M["maxCo_max"], M["maxAlphaCo_max"]))

        def add(metric, value, unit, extra=""):
            r = dict(base); r.update(metric=metric, value=("%.6g" % value) if isinstance(value, (int, float)) else value,
                                     unit=unit, status="inconclusive", notes=note + extra)
            rows.append(r)
        if "spout_Qliq_out_mean_hold_mLs_per_mm" in M:
            add("spout_liquid_out_mean_hold", M["spout_Qliq_out_mean_hold_mLs_per_mm"], "mL/s per mm depth",
                "; window %s s" % M.get("hold_window_s"))
            add("spout_liquid_out_cv_hold", M.get("spout_Qliq_out_cv_hold") or float("nan"), "-")
            add("spout_Q_dominant_freq", M.get("spout_Q_dominant_freq_Hz", float("nan")), "Hz",
                "; if equal to 1/(hold window) this is the decay trend, not a glug oscillation")
            add("spout_liquid_out_cum", M["spout_Vliq_out_cum_mL_per_mm"], "mL per mm depth")
            add("spout_air_in_cum", M["spout_Vair_in_cum_mL_per_mm"], "mL per mm depth")
        add("vent_liquid_out_cum", M["vent_Vliq_out_cum_mL_per_mm"], "mL per mm depth")
        add("vent_liquid_out_peak_rate", M["vent_Qliq_out_peak_mLs_per_mm"], "mL/s per mm depth")
        add("vent_air_in_cum", M["vent_Vair_in_cum_mL_per_mm"], "mL per mm depth")
        add("escaped_liquid_total", M["escaped_mL_per_mm"], "mL per mm depth")
        add("headspace_p_min", M["p_headspace_min_Pa"], "Pa (gauge)")
        add("headspace_p_max", M["p_headspace_max_Pa"], "Pa (gauge)")
        add("initial_liquid", M["V0_mL_per_mm"], "mL per mm depth")
    cols = ["case_id", "operating_state", "fill_fraction", "temperature_c", "mesh_level", "sim_time_s",
            "metric", "value", "unit", "mass_balance_err_pct", "status", "notes"]
    with open(os.path.join(EV, "summary.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cols); w.writeheader(); w.writerows(rows)


if __name__ == "__main__":
    for tag in sys.argv[1:]:
        M = process(tag)
        print(json.dumps(M, indent=1))
    summary()
