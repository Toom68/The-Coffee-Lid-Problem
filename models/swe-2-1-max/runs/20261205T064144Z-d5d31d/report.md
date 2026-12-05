# Coffee Lid Problem run report — provisional v01

Run: `20261205T064144Z-d5d31d`; candidate: `rotary-planar-twinport-v01`; model evidence: configuration/inheritance only, not backend attestation.

## Bottom line

A parametric, reproducible rotary planar-valve lid concept now exists and passes mesh/bed-fit/slicing generation checks. It is **not** a validated product submission. The real McCafé cup remains unmeasured, no physical print/test exists, food-contact suitability is unproven, and the first rim-latch structural screen failed/identified a high-risk design. The correct engineering interpretation is “promising printable architecture with major unresolved safety and fit risks,” not “better than the stock lid.”

## What exists

- CadQuery source: `scripts/build_cad.py`; deterministic parameter file: `design/parameters.json`.
- Six CAD solids: lid body, rotary dial, TPU valve gasket, TPU rim seal insert, rim-fit gauge, and an explicitly non-measured cup placeholder. STEP/STL/assembly exports and hashes are in `exports/candidate-v01/geometry-manifest.json`.
- Geometry validation: all five production/gauge STL parts are watertight, winding-consistent and within 180×180×180 mm; see `evidence/geometry-validation-v01.json`.
- Assembly/BOM documentation: `design/assembly-guide.md`, `design/bom.csv`.
- Three same-model worker reports: architecture scan, requirements/materials research, fluid/thermal preparation. Identity remains inherited/configuration evidence only.

## Evidence highlights

1. **Printability screen:** all five printable STL parts produced Bambu Studio A1-mini Generic PETG sliced projects at 0.2 mm layers with supports disabled. Extracted mass total is about 49.74 g including the gauge. TPU parts were sliced in PETG only as geometry/toolpath screens; exact TPU printability/material suitability remains unresolved. The slicer emitted a generic PETG bed-temperature warning recorded in `evidence/slicing-summary-v01.json`.
2. **Fluid screening:** high-fill 90° quasi-static rim-head scale is about 558 Pa at 22 °C. At 60 °C and 5 mL/s, the nominal 3×8 mm slot requires about 56 Pa ideally; a 1 mm air vent requires about 59 Pa while a 0.5 mm vent requires about 942 Pa. Fixed-volume steam/trapped-air bounds are large and demonstrate why pressure relief matters, but are not design loads.
3. **Structural screen:** a Gmsh/CalculiX rectangular cantilever approximation of the 6 mm rim latch under 0.55 mm imposed deflection produced high stress/force (analytic reference 17.6 N and 55 MPa; coarse FEA stress concentrations higher). This is a fail/risk result for the nominal latch, not proof of part failure. Rim retention must be redesigned after measuring the cup or interference must be reduced and compliance increased.
4. **Materials:** desk research favors PETG for prototype printability but it is thermally marginal at 90 °C. PLA is calibration-grade only; PP is attractive but difficult on the A1 mini; common TPU is not food-contact qualified. No finished printed article can be claimed food-contact safe.

## Requirement status

`results.csv` contains one row for each R01–R22 with explicit `pass`, `fail`, `inconclusive`, or `not_run` status. Only mesh topology/bed fit and sliced-project generation are currently marked pass, and their scope is narrow. R04/R13 are fail/risk because of the structural screen; R21 is fail because measured cup dimensions remain unavailable. Most performance rows are inconclusive or not run.

## Reproduce current evidence

From the repository root on the configured Windows/WSL toolchain:

```powershell
.\engineering.ps1 python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/scripts/build_cad.py
.\engineering.ps1 python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/scripts/validate_geometry.py
.\engineering.ps1 python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/fluid_thermal_prep.py
.\engineering.ps1 python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/scripts/run_latch_structural.py
python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/scripts/inspect_slicing.py
```

Slicing used the wrapper `.\engineering\slice-a1-mini.ps1` once per print-oriented STL. It exported offline `.3mf` projects only and did not connect to or start a printer.

## Critical blockers and next iteration

1. Measure at least three real Australian McCafé medium cups and stock lids. Do not use the current rim interface dimensionally.
2. Redesign the rim latch/seal compliance around measured rim geometry and lower snap stress; validate hot creep in the actual material/orientation.
3. Rework/verify close-biased valve sequencing, detents, partial-closure leakage and pressure-relief behaviour.
4. Select exact material SKUs and assess food-contact, cleaning, migration, hot creep and end-of-life. Do not use the current prototype for hot coffee.
5. Run design-specific OpenFOAM/structural cases only after geometry and boundary conditions are meaningful; current fluid results are first-order screens, not CFD validation.
6. Physical testing must follow `physical-test-plan.md`, starting with cool water and explicit operator acceptance criteria.

## Nonclaims

No claim is made of measured McCafé fit, spill-proofing, hot-coffee safety, food-contact suitability, superiority over the stock lid, or benchmark ranking eligibility.
