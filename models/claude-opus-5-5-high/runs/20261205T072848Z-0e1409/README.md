# claude-opus-5-5-high / 20261205T072848Z-0e1409 — CL-1 Twist-Lock Shutter Lid

**Verdict: provisional concept with partial simulated feasibility. Unranked.**
The McCafé cup and its stock lid were not measured, so every fit result is
relative to an *assumed* cup fixture. Nothing was printed or physically tested.

## Quick result

- **Design (v2.0).** Three printed parts with no supports and no non-printed parts:
  - **Body**, printed upside-down. It has a flat deck, a conical seal skirt, stop ribs, 12 cam-locked fingers, an arc spout and a permanently open stand-pipe vent.
  - **Cam ring.** A 15° twist locks the lid under the bead.
  - **Rotary shutter.** Closes the spout for carrying.
- **Problems addressed:** cup crushing and lid pop-off, spills while carrying, steam pressure, glugging, drips, cleaning and reuse. The fixes and their evidence are in `report.md` §2.
- **Key numbers.**
  - **Fingers:** root strain 0.80 % against a 1.2 % across-layer screening limit (CalculiX). Lock torque 0.5–0.6 N·m.
  - **Shutter:** analytic leakage through its gap is 0.04–0.8 mL/s at 20–50 µm gaps.
  - **Vent:** 0.5–0.7 mL/s with the cup on its side.
  - **2D CFD:** mass balance ≤ 0.009 %.
  - **Print:** about 46 g of PETG and about 2 h on the A1 mini per set.
- **Known failures.**
  - Hook engagement is only 0.18 mm on the assumed 89 mm rim.
  - The seal skirt needs about 8–45 N to push on (analytic, wet to dry paper), so the lid is not zero-insertion-force overall.
  - The printed shutter is a splash guard, not a seal.
  - PLA and PETG would soften at 90 °C.
  - CFD is 2D only, and its cases used mixed design revisions.

## Inspect

| What | Where |
|---|---|
| Technical argument and its limits | [report.md](report.md) |
| Requirements → status → evidence | [requirements.csv](requirements.csv) |
| Raw metrics (template columns) | [results.csv](results.csv) |
| Assumptions (all cup values) | [assumptions.md](assumptions.md) |
| Alternatives, iterations, failures | [decisions.md](decisions.md) |
| Research, prior art, materials | [research.md](research.md) |
| Physical test plan | [physical-test-plan.md](physical-test-plan.md) |
| Parametric CAD (source of truth) | [design/params.py](design/params.py), [design/cl1_cad.py](design/cl1_cad.py) |
| STEP/STL exports, BOM, Onshape guide | [exports/ASSEMBLY.md](exports/ASSEMBLY.md) |
| A1 mini sliced projects + profiles | `slicing/{petg,pla}/<part>/` and [slicing/slice_inspection.csv](slicing/slice_inspection.csv) |
| FEA / CFD evidence | `evidence/fea/`, `evidence/cfd/`, plus [review/W3-report.md](review/W3-report.md) and [review/W2-report.md](review/W2-report.md) |
| Worker briefs, review | `review/` |
| Identity, hashes, resources | [run.json](run.json) |
| Artifact hashes | [artifacts.json](artifacts.json) |

## Reproduce

Run from the repository root (PowerShell):

```powershell
wsl --distribution Ubuntu-24.04 --exec coffee-engineering bash models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/reproduce.sh quick
.\models\claude-opus-5-5-high\runs\20261205T072848Z-0e1409\scripts\slice_all.ps1
```

- **`quick`** takes about 3–5 min. It runs the CAD build and checks, the exports, the analytic screening, slice inspection and results compilation.
- **`full`** adds the CalculiX and OpenFOAM screening runs, about 1–2 h with 2 threads.
- **On failure** the script stops at the first non-zero exit.
- **Slicing** uses the Windows Bambu Studio through the shared helper. It only exports files; it never prints.

**Reproduction check (2026-12-05 09:08Z).** `reproduce.sh quick` ran end to end and exited 0, and all hard CAD checks passed.
- **STL files:** the regenerated files were byte-identical to the committed ones.
- **STEP files:** their SHA-256 hashes change on every rebuild, because OpenCASCADE writes a timestamp into the `FILE_NAME` line. The geometry in them was unchanged.
- **Committed STEP files and `artifacts.json`:** both come from that check run.
