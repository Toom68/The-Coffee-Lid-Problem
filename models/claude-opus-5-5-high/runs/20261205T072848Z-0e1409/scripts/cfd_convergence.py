#!/usr/bin/env python3
"""W2: mesh-sensitivity table for drink-45 (h=1.0 vs h=0.7 mm) from *_metrics.json."""
import csv
import json
import os

EV = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "evidence", "cfd")
a = json.load(open(os.path.join(EV, "drink-45_fill0.8_h1.0_metrics.json")))
b = json.load(open(os.path.join(EV, "drink-45_fill0.8_h0.7_metrics.json")))
keys = [("spout_Qliq_out_mean_hold_mLs_per_mm", "mL/s per mm"),
        ("spout_Vliq_out_cum_mL_per_mm", "mL per mm"),
        ("spout_Qliq_out_peak_mLs_per_mm", "mL/s per mm"),
        ("spout_first_liquid_t_s", "s"),
        ("spout_Vair_in_cum_mL_per_mm", "mL per mm"),
        ("vent_Vair_in_cum_mL_per_mm", "mL per mm"),
        ("escaped_mL_per_mm", "mL per mm"),
        ("p_headspace_min_Pa", "Pa"),
        ("V0_mL_per_mm", "mL per mm"),
        ("massbal_err_pct_final", "%"),
        ("maxCo_max", "-"), ("maxAlphaCo_max", "-"), ("n_steps", "-"), ("wall_s", "s")]
rows = []
for k, u in keys:
    va, vb = a[k], b[k]
    ch = (vb - va) / abs(va) * 100 if va else float("nan")
    rows.append(dict(metric=k, unit=u, h1p0=va, h0p7=vb, change_pct="%.2f" % ch))
# escaped fraction normalised by each mesh's own V0
fa = a["spout_Vliq_out_cum_mL_per_mm"] / a["V0_mL_per_mm"] * 100
fb = b["spout_Vliq_out_cum_mL_per_mm"] / b["V0_mL_per_mm"] * 100
rows.append(dict(metric="spout_out_fraction_of_V0", unit="%", h1p0=fa, h0p7=fb,
                 change_pct="%.2f" % ((fb - fa) / fa * 100)))
with open(os.path.join(EV, "mesh_convergence_drink45.csv"), "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=["metric", "unit", "h1p0", "h0p7", "change_pct"])
    w.writeheader(); w.writerows(rows)
for r in rows:
    print(r)
