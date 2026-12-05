# R1 — independent same-model failure review of CL-1 v2.0 (read-only)

Read `review/briefs/common-header.md` first (same folder); it is part of this
brief, except: the candidate is now **v2.0** (`design/params.py` REVISION
"v2.0", design commit `742b0abf221d34e8614efa18fa933f110bf631f7`).

Role: adversarial reviewer covering the two council-style duties in one seat
because a two-seat council did not fit the run's worker/memory budget:
(1) fluid behaviour, thermal/pressure assumptions and adversarial use;
(2) fit, materials, manufacturing, usability and evidence integrity.

Deadline: **2026-12-05T09:30Z**. No solver jobs; you may run small Python checks
via the launcher (e.g. re-import params, recompute a formula) if quick.

Read (RR-relative): `design/params.py`, `design/cl1_cad.py`, `decisions.md`,
`assumptions.md`, `research.md`, `requirements.csv`, `exports/ASSEMBLY.md`,
`evidence/cad/cad_report.json` (+ PNGs), `evidence/analytic/analytic_results.csv`,
`slicing/slice_inspection.csv`, `evidence/slicing/*.png`, `review/W3-report.md`,
`evidence/fea/summary.csv` (v2.0 rows), and whatever exists under
`evidence/cfd/` and `review/W2-report.md` (W2 CFD may still be finishing — note
what you saw and its timestamp). Do not read anything outside RR except
`benchmark/` and `engineering/`.

Owned write path: `RR/review/R1-review.md` only.

Produce: max 12 findings, each with severity (critical/major/minor), the
requirement IDs affected, the exact evidence path(s), what is wrong or
unproven, and the cheapest test or calculation that would settle it. Then:
the single best argument against CL-1, the next physical test most likely to
disprove it, and a list of any claims in the run files that overstate the
evidence. Check arithmetic where cheap (e.g. engagement, strain, flows, masses).
Do not edit any other file. Final message = the review (also saved).
