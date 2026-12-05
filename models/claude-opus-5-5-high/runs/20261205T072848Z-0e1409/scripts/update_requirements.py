"""Apply the parent's evidence-based status to requirements.csv (adds evidence columns).
Statuses: pass / fail / inconclusive / not_run / not_applicable. No frozen thresholds
exist, so `pass` is only used for binary geometric facts.
"""
import csv
import os

RR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
P = os.path.join(RR, "requirements.csv")
S = {
 "R-LEAK-01": ("inconclusive", "analytic", "evidence/analytic/analytic_results.csv", "fill 0.95 level z=-3.8 is below the bead crown; only the vent is open in CARRY; carry-upright CFD not run"),
 "R-LEAK-02": ("inconclusive", "simulated 2D", "evidence/cfd/summary.csv", "2D planar VoF carry-slosh-x on v1.2 deck geometry, partial duration; rim seal idealised closed"),
 "R-LEAK-03": ("not_run", "", "", ""),
 "R-LEAK-04": ("not_run", "", "evidence/cfd/summary.csv", "see W2 report if a tilt case was added"),
 "R-LEAK-05": ("inconclusive", "analytic + simulated 2D", "evidence/analytic/analytic_results.csv; evidence/cfd/summary.csv", "open vent 0.5-0.7 mL/s with vent lowest (analytic); shutter face gap leakage 0.0007-8 mL/s for 5-100 um gaps: printed face seal is a splash guard, not a seal"),
 "R-LEAK-06": ("inconclusive", "CAD + analytic", "evidence/cad/cad_report.json; decisions.md D-08", "skirt interference 0.25 mm nominal; contact lost on smaller cups in the assumed envelope; never simulated"),
 "R-LEAK-07": ("not_run", "slicing", "evidence/slicing/toolpaths_body_zoom.png", "skirt is 1 wall + gap infill line: porosity path to test"),
 "R-LEAK-08": ("inconclusive", "analytic", "evidence/analytic/analytic_results.csv", "pivot pin hole and shutter ridge are unsealed printed contacts"),
 "R-DRIP-01": ("not_run", "", "", "drain-back countersink designed, untested"),
 "R-DRIP-02": ("not_run", "", "", ""),
 "R-DRIP-03": ("not_run", "", "", ""),
 "R-DRIP-04": ("not_run", "", "", ""),
 "R-FLOW-01": ("inconclusive", "simulated 2D + analytic", "evidence/cfd/summary.csv; evidence/analytic/analytic_results.csv", "2D per-mm-depth flow on v1.x deck; 3D scaling not validated"),
 "R-FLOW-02": ("inconclusive", "simulated 2D", "evidence/cfd/summary.csv", "headspace pressure excursions of a few Pa in drink-45 (2D)"),
 "R-FLOW-03": ("not_run", "", "", ""),
 "R-FLOW-04": ("not_run", "", "", ""),
 "R-FLOW-05": ("inconclusive", "CAD", "evidence/cad/cad_report.json", "slot outer edge 12 mm inside the lid edge; lid 18.4 mm tall"),
 "R-FLOW-06": ("inconclusive", "CAD", "evidence/cad/cad_report.json", "open spout area ~98 mm2 + vent"),
 "R-FLOW-07": ("inconclusive", "design review", "exports/ASSEMBLY.md", "shutter opens in one rotation sense only"),
 "R-FLOW-08": ("not_run", "", "", ""),
 "R-PRES-01": ("inconclusive", "analytic", "evidence/analytic/analytic_results.csv", "a sealed lid would see +28..+88 kPa on hot filling: vent is permanently open by design"),
 "R-PRES-02": ("inconclusive", "simulated 2D + analytic", "evidence/cfd/summary.csv", ""),
 "R-PRES-03": ("inconclusive", "analytic", "evidence/analytic/analytic_results.csv", "0.5-1.9 kPa headspace for 10-20 mL squeezed in 0.5 s through the vent alone"),
 "R-HEAT-01": ("inconclusive", "analytic", "evidence/analytic/analytic_results.csv", "deck outer surface ~78-87 C at 90 C liquid (1-D model)"),
 "R-HEAT-02": ("not_run", "", "", ""),
 "R-HEAT-03": ("fail", "published + analytic", "research.md s3; evidence/analytic/analytic_results.csv", "for PLA/PETG at 90 C against the PROPOSED (not contract) threshold: HDT (0.45 MPa) <= 69 C vs deck ~84 C; PCTG/PP not established"),
 "R-HEAT-04": ("not_run", "", "", "creep not modelled"),
 "R-HEAT-05": ("not_run", "", "", ""),
 "R-ATT-01": ("inconclusive", "CAD + analytic", "evidence/cad/cad_report.json; evidence/analytic/analytic_results.csv", "fingers clear a 91 mm rim by 0.1 mm (ZIF); seal skirt push-on 22-45 N dry, 8-17 N wet paper (analytic)"),
 "R-ATT-02": ("inconclusive", "simulated (CalculiX)", "evidence/fea/summary.csv; review/W3-report.md", "v2.0 lock torque 0.48-0.61 N m (mu 0.2-0.4 assumed)"),
 "R-ATT-03": ("inconclusive", "simulated (CalculiX)", "evidence/fea/summary.csv; review/W3-report.md", "v2.0: 10.7 N/finger to the 1.2 % across-layer limit at 22 C (~128 N lid); 3-4 N/finger at 75-90 C with assumed moduli; paper bead not modelled"),
 "R-ATT-04": ("not_run", "", "", ""),
 "R-ATT-05": ("not_run", "", "", ""),
 "R-ATT-06": ("not_run", "", "", ""),
 "R-ATT-07": ("fail", "simulated (CalculiX)", "evidence/fea/summary.csv; review/W3-report.md", "v2.0 FEA engagement 0.18 / 0.68 / 1.18 mm on assumed 89 / 90 / 91 mm rims (0.5 mm criterion): fails at the small end of the ASSUMED envelope"),
 "R-ATT-08": ("not_run", "", "", ""),
 "R-ATT-09": ("not_run", "", "", "no lock indicator in v2.0"),
 "R-CLEAN-01": ("not_run", "", "", ""),
 "R-CLEAN-02": ("not_run", "", "", ""),
 "R-CLEAN-03": ("inconclusive", "design review", "exports/ASSEMBLY.md", "3 parts, tool-free disassembly; finger/skirt gaps 0.7-1.0 mm are brush-limited"),
 "R-CLEAN-04": ("not_run", "", "", ""),
 "R-CLEAN-05": ("not_run", "", "research.md s3", "finished printed article food-contact suitability not established"),
 "R-CLEAN-06": ("inconclusive", "CAD", "exports/ASSEMBLY.md", "shutter is the smallest part (2.7 g, 88 mm sector)"),
 "R-MFG-01": ("not_run", "", "", ""),
 "R-MFG-02": ("not_run", "", "", ""),
 "R-MFG-03": ("inconclusive", "simulated (CalculiX)", "evidence/fea/summary.csv", "v2.0 root strain 0.80 % peak (0.85 % at +0.2 mm) vs 1.2 % screening limit; v1.3 failed at 1.85 %"),
 "R-MFG-04": ("inconclusive", "simulated (CalculiX)", "review/W3-report.md", "worst +/-0.2 mm stack drops 90 mm-rim engagement to 0.32 mm"),
 "R-MFG-05": ("inconclusive", "slicing", "slicing/slice_inspection.csv", "sliced support-free (supports disabled); 36 small overhang features (hooks/bumps) not print-verified"),
 "R-MFG-06": ("not_run", "", "", ""),
 "R-MFG-07": ("inconclusive", "slicing", "slicing/slice_inspection.csv", "46.2 g PETG per set (15 % infill)"),
 "R-MFG-08": ("pass", "CAD + slicing", "evidence/cad/cad_report.json; slicing/slice_inspection.csv", "fits 180 mm build volume (largest part 103 mm OD x 22.6 mm); ~2.0 h total estimate (time has no threshold)"),
 "R-MFG-09": ("inconclusive", "assumed price", "exports/ASSEMBLY.md", "~AUD 1.60 filament at assumed AUD 35/kg"),
 "R-MFG-10": ("inconclusive", "design review", "", "single polymer per set; reusable; recyclability of printed PETG not established"),
}
rows = list(csv.DictReader(open(P, encoding="utf-8")))
fields = list(rows[0].keys())
for c in ("status_basis", "evidence_path", "status_note", "status_revision"):
    if c not in fields:
        fields.append(c)
for r in rows:
    st = S.get(r["id"])
    if st:
        r["status"], r["status_basis"], r["evidence_path"], r["status_note"] = st
        r["status_revision"] = "CL-1 v2.0"
missing = [r["id"] for r in rows if r["id"] not in S]
with open(P, "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=fields)
    w.writeheader()
    w.writerows(rows)
from collections import Counter
print(Counter(r["status"] for r in rows), "unmapped:", missing)
