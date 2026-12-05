"""Compile RR/results.csv (benchmark template columns) from the evidence files.

Sources: evidence/analytic/analytic_results.csv, evidence/cad/cad_report.json,
slicing/slice_inspection.json, evidence/cfd/summary.csv, evidence/fea/summary.csv.
Statuses are copied from the source; nothing is promoted to `pass` because the
contract has no frozen thresholds.

Run: wsl --distribution Ubuntu-24.04 --exec coffee-engineering python \
     models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/compile_results.py
"""
import csv
import json
import os

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
COLS = ["requirement_id", "case_id", "candidate_id", "operating_state", "temperature_c", "fill_fraction", "metric",
        "value", "unit", "baseline_value", "uncertainty", "method", "status", "evidence_path", "geometry_sha256", "notes"]
rows = []
cad = json.load(open(os.path.join(RR, "evidence", "cad", "cad_report.json")))
body_sha = cad["parts"]["cl1_body"]["step_sha256"]
CAND = "CL-1-" + cad["revision"]


def row(**k):
    r = {c: "" for c in COLS}
    r.update(candidate_id=CAND, baseline_value="not available (stock lid not characterised)")
    r.update(k)
    rows.append(r)


# analytic
for r in csv.DictReader(open(os.path.join(RR, "evidence", "analytic", "analytic_results.csv"))):
    r["candidate_id"] = CAND
    r["geometry_sha256"] = "params " + cad["revision"]
    r["baseline_value"] = "not available"
    rows.append({c: r.get(c, "") for c in COLS})

# CAD
for name, p in cad["parts"].items():
    m = p["mesh"]
    ok = p["valid"] and p["n_solids"] == 1 and m["watertight"] and m["winding_consistent"]
    row(requirement_id="R-MFG-08", case_id="cad-integrity", operating_state="n/a", metric=f"{name}_valid_single_watertight",
        value=str(ok), unit="bool", method="CAD (CadQuery/OCC + trimesh)", status="pass" if ok else "fail",
        uncertainty="geometric check only", evidence_path="evidence/cad/cad_report.json",
        geometry_sha256=p["step_sha256"], notes=f"volume {p['volume_mm3']} mm3; bbox {p['bbox_mm']}")
    if "mass_g_petg_solid" in p:
        row(requirement_id="R-MFG-07", case_id="cad-mass", operating_state="n/a", metric=f"{name}_solid_mass_petg",
            value=p["mass_g_petg_solid"], unit="g", method="CAD volume x assumed density", status="inconclusive",
            evidence_path="evidence/cad/cad_report.json", geometry_sha256=p["step_sha256"],
            notes="100 % solid; slicer mass (15 % infill) reported separately")
for k, v in cad["interference_mm3"].items():
    row(requirement_id="R-ATT-01" if "cup" in k else "R-ATT-02", case_id="cad-interference", operating_state=k.split(" ")[0],
        metric="intersection_volume_" + k.split(" (")[0], value=v, unit="mm3", method="CAD boolean (rigid)",
        status="inconclusive", evidence_path="evidence/cad/cad_report.json", geometry_sha256=body_sha,
        notes=k)
for k, v in cad["key_dimensions_mm"].items():
    row(requirement_id={"hook_engagement": "R-ATT-07", "insertion": "R-ATT-01", "spout": "R-FLOW-01",
                        "vent": "R-PRES-01", "slot_to": "R-FLOW-05", "finger_root": "R-MFG-03"}.get(
        next((x for x in ("hook_engagement", "insertion", "spout", "vent", "slot_to", "finger_root") if k.startswith(x)), ""),
        "CTX-GEOM"),
        case_id="cad-dimension", operating_state="carry", metric=k, value=json.dumps(v) if isinstance(v, list) else v,
        unit="mm" if "pct" not in k and "area" not in k else ("%" if "pct" in k else "mm2"), method="CAD parameters",
        status="inconclusive", evidence_path="evidence/cad/cad_report.json", geometry_sha256=body_sha,
        notes="relative to the ASSUMED cup fixture")

# slicing
sl = json.load(open(os.path.join(RR, "slicing", "slice_inspection.json")))
for s in sl:
    for metric, val, unit, req in (("est_print_time", s["est_time"], "h m s", "R-MFG-08"),
                                   ("filament_mass", s["filament_g"], "g", "R-MFG-07"),
                                   ("support_extrusions", s["support_lines"], "count", "R-MFG-05")):
        row(requirement_id=req, case_id=f"slice-{s['material']}", operating_state="print", metric=f"{s['part']}_{metric}",
            value=val, unit=unit, method="Bambu Studio 02.05.00.66 CLI, official A1 mini 0.4 / 0.20 Standard / Textured PEI",
            status="pass" if (metric == "support_extrusions" and val == 0) else "inconclusive",
            evidence_path="slicing/slice_inspection.json", geometry_sha256=s["project_sha256"],
            notes="sliced only; nothing printed. 15 % sparse infill default")

# CFD / FEA worker summaries
for kind, path in (("cfd", os.path.join(RR, "evidence", "cfd", "summary.csv")),
                   ("fea", os.path.join(RR, "evidence", "fea", "summary.csv"))):
    if not os.path.exists(path):
        row(requirement_id="R-LEAK-02" if kind == "cfd" else "R-ATT-03", case_id=f"{kind}-all", metric="not produced",
            status="not_run", method=kind, notes="worker summary missing")
        continue
    for r in csv.DictReader(open(path)):
        req = r.get("requirement_id") or {"drink": "R-FLOW-01", "carry-slosh": "R-LEAK-02", "tip-over": "R-LEAK-05",
                                          "tilt": "R-LEAK-04", "L1": "R-ATT-02", "L2": "R-ATT-03", "L3": "R-PRES-03"}.get(
            next((x for x in ("drink", "carry-slosh", "tip-over", "tilt", "L1", "L2", "L3") if r.get("case_id", "").startswith(x)), ""), "")
        row(requirement_id=req, case_id=r.get("case_id", ""), operating_state=r.get("operating_state", r.get("material", "")),
            temperature_c=r.get("temperature_c", ""), fill_fraction=r.get("fill_fraction", ""),
            metric=f"{r.get('metric', '')} [mesh {r.get('mesh_level', '')}]", value=r.get("value", ""), unit=r.get("unit", ""),
            method="simulated: OpenFOAM 14 incompressibleVoF 2D" if kind == "cfd" else "simulated: CalculiX 2.21",
            status=r.get("status", "inconclusive"), uncertainty=r.get("mass_balance_err_pct", "") and f"mass balance err {r.get('mass_balance_err_pct')} %",
            evidence_path=os.path.relpath(path, RR), geometry_sha256="params (worker-imported; see worker report)",
            notes=(("revision " + r["revision"] + "; ") if r.get("revision") else "") + (r.get("material", "") + " " + r.get("notes", "")).strip())

with open(os.path.join(RR, "results.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=COLS)
    w.writeheader()
    w.writerows(rows)
print(len(rows), "rows ->", os.path.join(RR, "results.csv"))
