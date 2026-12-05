"""First-order analytical screening for CL-1 (v1 parameters).

Every number produced here is ANALYTICAL with stated assumptions; none is a
measurement. Output: RR/evidence/analytic/analytic_results.csv + .json.

Run: wsl --distribution Ubuntu-24.04 --exec coffee-engineering python \
     models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/analytic_screening.py
"""
import csv
import json
import math
import os
import sys

import numpy as np
from scipy.optimize import brentq

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RR, "design"))
import params as P  # noqa: E402

OUT = os.path.join(RR, "evidence", "analytic")
os.makedirs(OUT, exist_ok=True)
rows = []


def add(req, case, metric, value, unit, state, temp="", fill="", notes=""):
    rows.append(dict(requirement_id=req, case_id=case, candidate_id="CL-1-" + P.REVISION, operating_state=state,
                     temperature_c=temp, fill_fraction=fill, metric=metric,
                     value=(round(value, 4) if isinstance(value, float) else value), unit=unit,
                     baseline_value="", uncertainty="first-order model-form; see notes", method="analytical",
                     status="inconclusive", evidence_path="evidence/analytic/analytic_results.csv",
                     geometry_sha256="params " + P.REVISION, notes=notes))


# ------------------------------------------------------------------ fluid properties
# Water as coffee surrogate. Values: standard saturated-water tables (e.g. Incropera
# Table A.6 / NIST webbook); rounded. Coffee with milk differs (sigma lower, mu higher).
WATER = {22: dict(rho=998.0, mu=9.5e-4, sigma=0.0724, psat=2.64e3),
         60: dict(rho=983.0, mu=4.67e-4, sigma=0.0662, psat=19.9e3),
         75: dict(rho=975.0, mu=3.78e-4, sigma=0.0636, psat=38.6e3),
         90: dict(rho=965.0, mu=3.15e-4, sigma=0.0608, psat=70.1e3)}
P_ATM = 101.325e3
RHO_AIR = 1.1
G = 9.81

# ------------------------------------------------------------------ cup geometry (ASSUMED fixture)
H = P.CUP_HEIGHT
r_top, r_bot = P.CUP_TOP_ID / 2, P.CUP_BOTTOM_ID / 2


def vol_below(z):  # mm^3 of frustum interior from floor up to height z (z<=0)
    h = z + H
    r = P.cup_inner_r(z)
    return math.pi * h / 3 * (r_bot ** 2 + r_bot * r + r ** 2)


V_cap = vol_below(0.0)
add("CTX-GEOM", "geometry", "assumed_cup_capacity_to_rim_crown", V_cap / 1000, "mL", "n/a",
    notes="ASSUMED fixture, not McCafe; fill plane assumed = rim crown")
levels = {}
for f in (0.5, 0.8, 0.95):
    z = brentq(lambda zz: vol_below(zz) - f * V_cap, -H + 1e-6, 0.0)
    levels[f] = z
    add("CTX-GEOM", "geometry", "initial_liquid_level_z", z, "mm", "carry", fill=f,
        notes="z=0 rim crown; seal skirt tip at z=%.1f" % P.SEAL_LIP_Z)
deck_bot = P.DECK_Z - P.DECK_T
head_vol = math.pi * (P.SEAL_SKIRT_ROOT_R - P.SEAL_SKIRT_T) ** 2 * deck_bot
add("R-PRES-01", "geometry", "headspace_volume_above_rim_inside_skirt", head_vol / 1000, "mL", "carry",
    notes=f"extra headspace added by the {P.DECK_Z:g} mm-high lid (helps foam/slosh, costs height and delays spout wetting)")

# ------------------------------------------------------------------ sealed-lid pressure (why the vent is permanent)
for T in (60, 75, 90):
    T_air0 = 25.0
    psat0 = 3.17e3
    p_air0 = P_ATM - psat0
    p_air = p_air0 * (T + 273.15) / (T_air0 + 273.15)
    p_tot = p_air + WATER[T]["psat"]
    add("R-PRES-01", "sealed-heating", "overpressure_if_fully_sealed_air25C_heated_and_saturated",
        (p_tot - P_ATM) / 1000, "kPa", "carry (hypothetical sealed)", temp=T,
        notes="ideal gas + saturated vapour, rigid volume; upper bound motivating a permanently open vent")
    # cooling from T to 22 after sealing at T (vacuum)
    p_air_T = P_ATM - WATER[T]["psat"]
    p_end = p_air_T * (22 + 273.15) / (T + 273.15) + WATER[22]["psat"]
    add("R-PRES-01", "sealed-cooling", "underpressure_if_sealed_at_T_then_cooled_to_22C",
        (p_end - P_ATM) / 1000, "kPa", "carry (hypothetical sealed)", temp=T,
        notes="negative = vacuum; would buckle a paper cup / cause inrush on opening")

# ------------------------------------------------------------------ vent air flow during drinking / squeezing
A_vent = math.pi * (P.VENT_D * 1e-3) ** 2 / 4
CD = 0.6
for q_ml in (5, 10, 20):
    v = q_ml * 1e-6 / (CD * A_vent)
    dp = 0.5 * RHO_AIR * v ** 2
    add("R-FLOW-02", "drink-air-replacement", "vent_pressure_drop_if_all_air_enters_via_vent", dp, "Pa", "drink",
        notes=f"air inflow = liquid outflow {q_ml} mL/s, Cd=0.6 (assumed); wide spout also admits air")
for dv_ml, dt in ((10, 0.5), (20, 0.5)):
    v = dv_ml * 1e-6 / dt / (CD * A_vent)
    add("R-PRES-03", "squeeze", "headspace_overpressure_vent_only", 0.5 * RHO_AIR * v ** 2, "Pa", "carry",
        notes=f"squeeze displaces {dv_ml} mL in {dt}s; shutter closed; pressure also drives shutter-gap leakage")


# ------------------------------------------------------------------ liquid leakage through the permanently open vent in tip-over
def tube_flow(dp, d_m, L_m, rho, mu):
    """Orifice entry loss + Hagen-Poiseuille wall friction in series; returns m^3/s."""
    A = math.pi * d_m ** 2 / 4
    f = lambda v: rho * v ** 2 / (2 * CD ** 2) + 32 * mu * L_m * v / d_m ** 2 - dp
    v = brentq(f, 0.0, 50.0)
    return v * A, v * d_m * rho / mu


def side_head(fill):
    """Cup lying on its side (axis horizontal). Approximate the cross-section near the lid
    by the top inner circle r_top and the liquid level from the fill volume of a tilted
    frustum computed by Monte-Carlo integration. Returns head (mm) above the vent when the
    vent is at its lowest position (worst case) and at its highest (best case)."""
    rng = np.random.default_rng(1)
    n = 400000
    zs = rng.uniform(-H, 0, n)
    rr = np.sqrt(rng.uniform(0, 1, n)) * np.array([P.cup_inner_r(z) for z in zs[:2000]]).max()
    th = rng.uniform(0, 2 * math.pi, n)
    rlim = r_top - (r_top - r_bot) * (-zs) / H
    inside = rr <= rlim
    y = (rr * np.sin(th))[inside]       # vertical coordinate when lying on its side
    yl = np.quantile(y, fill)            # liquid fills the lowest `fill` fraction
    return yl - (-P.VENT_R), yl - P.VENT_R, yl


for T in (60, 90):
    w = WATER[T]
    for f in (0.5, 0.8, 0.95):
        h_low, h_high, yl = side_head(f)
        for label, h in (("vent_lowest", h_low), ("vent_highest", h_high)):
            if h <= 0:
                add("R-LEAK-05", "tip-over", f"vent_leak_rate_{label}", 0.0, "mL/s", "carry", T, f,
                    notes=f"vent above liquid level (head {h:.1f} mm)")
                continue
            dp = w["rho"] * G * h * 1e-3
            q, re = tube_flow(dp, P.VENT_D * 1e-3, (P.VENT_STANDPIPE + P.DECK_T) * 1e-3, w["rho"], w["mu"])
            add("R-LEAK-05", "tip-over", f"vent_leak_rate_{label}", q * 1e6, "mL/s", "carry", T, f,
                notes=f"head {h:.1f} mm, Re {re:.0f}; 10 s tip-over -> {q * 1e7:.1f} mL; wetting PETG: no capillary hold-off")
        # capillary hold-off if hydrophobic (PP, theta ~95-100 deg) - only valid before wetting
        for theta in (100.0,):
            dp_cap = -4 * w["sigma"] * math.cos(math.radians(theta)) / (P.VENT_D * 1e-3)
            add("R-LEAK-05", "tip-over", "vent_capillary_holdoff_if_theta_100deg", dp_cap, "Pa", "carry", T, f,
                notes=f"= {dp_cap / (w['rho'] * G) * 1e3:.1f} mm head; negligible vs side-lying head")

# vent diameter sensitivity at 90 C, fill 0.8, worst orientation
h_low, _, _ = side_head(0.8)
for d in (0.6, 0.8, 1.0, 1.2, 1.5):
    w = WATER[90]
    q, re = tube_flow(w["rho"] * G * h_low * 1e-3, d * 1e-3, (P.VENT_STANDPIPE + P.DECK_T) * 1e-3, w["rho"], w["mu"])
    add("R-LEAK-05", "tip-over-vent-sensitivity", f"vent_leak_rate_d{d}mm", q * 1e6, "mL/s", "carry", 90, 0.8,
        notes=f"head {h_low:.1f} mm worst orientation")

# ------------------------------------------------------------------ shutter face-gap leakage (printed face seal)
ridge_perim = 2 * (P.SPOUT_W + 2 * (P.SPOUT_CHAMFER + 0.6)) + 2 * (P.SPOUT_L + 2 * (P.SPOUT_CHAMFER + 0.6))
for T in (60, 90):
    w = WATER[T]
    h_low, _, _ = side_head(0.8)
    dp = w["rho"] * G * h_low * 1e-3
    for gap_um in (5, 20, 50, 100):
        h = gap_um * 1e-6
        q = ridge_perim * 1e-3 * h ** 3 * dp / (12 * w["mu"] * P.SEAL_RIDGE_W * 1e-3)
        add("R-LEAK-05", "tip-over", f"shutter_ridge_gap_leak_gap{gap_um}um", q * 1e6, "mL/s", "carry", T, 0.8,
            notes=f"plane-Poiseuille across {P.SEAL_RIDGE_W} mm ridge, perimeter {ridge_perim:.0f} mm, head {h_low:.0f} mm;"
                  " FDM flatness is typically tens of um or worse (assumed, unmeasured)")

# ------------------------------------------------------------------ drinking flow through the arc spout
A_sp = math.radians(P.SPOUT_SPAN_DEG) / 2 * (P.SPOUT_R_OUT ** 2 - P.SPOUT_R_IN ** 2) * 1e-6
add("R-FLOW-01", "drink", "spout_open_area", A_sp * 1e6, "mm2", "drink")
for hmm in (2, 5, 10):
    q = CD * A_sp * math.sqrt(2 * G * hmm * 1e-3)
    add("R-FLOW-01", "drink", f"spout_orifice_flow_head{hmm}mm", q * 1e6, "mL/s", "drink",
        notes="fully flooded slot, Cd 0.6 (assumed); real sip is partially flooded with air counterflow")

# ------------------------------------------------------------------ deck temperature (1-D conduction)
k_petg, k_pp = 0.20, 0.20     # W/mK (typical datasheet order; assumed)
for T in (60, 75, 90):
    for h_out in (5.0, 10.0, 25.0):
        h_in = 1000.0          # condensing vapour on the underside (assumed order of magnitude)
        R = 1 / h_in + P.DECK_T * 1e-3 / k_petg + 1 / h_out
        q = (T - 22) / R
        T_out = 22 + q / h_out
        add("R-HEAT-01", "thermal-hold", f"deck_outer_surface_temp_hout{h_out:g}", T_out, "degC", "carry", T,
            notes="steady 1-D; inner condensing film assumed; lid runs within ~1-10 K of the liquid")
    e_pl, e_skin = math.sqrt(0.2 * 1270 * 1200), 1100.0   # effusivities (W s^0.5/m^2K); skin value assumed
    T_out = 22 + (T - 22) / (1 / 1000 + 0.008 + 0.1) / 10
    add("R-HEAT-01", "thermal-hold", "instant_contact_temp_lip_on_deck_edge", (e_pl * T_out + e_skin * 34) / (e_pl + e_skin),
        "degC", "drink", T, notes="semi-infinite contact model; deck edge assumed at deck temperature (h_out 10)")

# ------------------------------------------------------------------ seal-skirt hoop load and insertion force
# Skirt tip band (axial height b) and paper wall band act as two rings in series
# (hoop stiffness E*A/r^2 per unit circumference). Cantilever bending of the skirt
# adds a parallel, softer path and is neglected (conservative-high force).
# E values: PETG HF 1810 MPa in-plane (W1 research.md, secondary transcription);
# paper/board 4000 MPa dry and 1000 MPa wet are ASSUMED orders of magnitude.
r_s = P.cup_inner_r(P.SEAL_LIP_Z)
for interf in sorted({0.15, 0.3, 0.6, P.SEAL_LIP_INTERF}):
    for e_paper, lab in ((4000.0, "dry"), (1000.0, "wet")):
        for mu in (0.2, 0.4):
            b = 3.0
            k_lid = 1810.0 * P.SEAL_SKIRT_T * b
            k_pap = e_paper * P.CUP_WALL_T * b
            d_lid = interf * k_pap / (k_lid + k_pap)
            q = k_lid * d_lid / r_s ** 2            # N per mm of circumference
            N_tot = q * 2 * math.pi * r_s
            F_ins = mu * N_tot
            if mu == 0.2:
                add("R-ATT-01", "fit-analytic", f"seal_skirt_total_radial_load_interf{interf}_{lab}", N_tot, "N", "unlocked->fitted",
                    22, notes=f"lid hoop strain {100 * d_lid / r_s:.2f} %, paper takes {interf - d_lid:.2f} mm")
            add("R-ATT-01", "fit-analytic", f"insertion_force_mu{mu}_interf{interf}_{lab}", F_ins, "N", "unlocked->fitted", 22,
                notes="friction only, rigid-ring series model; contradicts the zero-insertion intent when large")

# ------------------------------------------------------------------ mouth geometry
add("R-FLOW-05", "geometry", "slot_outer_edge_to_lid_outer_edge", P.RING_OD_R + 0.6 - P.SPOUT_R_OUT, "mm", "drink",
    notes="stock 90-series lids are typically closer; larger mouth opening needed (unmeasured comparison)")

# ------------------------------------------------------------------ write
with open(os.path.join(OUT, "analytic_results.csv"), "w", newline="") as f:
    wr = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    wr.writeheader()
    wr.writerows(rows)
with open(os.path.join(OUT, "analytic_results.json"), "w") as f:
    json.dump(rows, f, indent=1)
for r in rows:
    print(f"{r['requirement_id']:10s} {r['case_id']:26s} {r['metric']:58s} T={r['temperature_c']!s:3s} f={r['fill_fraction']!s:4s} {r['value']} {r['unit']}")
