# Fluid/thermal preparation report

Parent run: `20261205T064144Z-d5d31d`
Worker task: fluid/thermal analysis preparation
Owned directory: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/`
Report date: 2026-12-05

## Outcome

**Completed.** The bounded preparation task was performed without a heavy solver job. An executable lightweight Python module, reproducible CSV/JSON outputs, a CFD/structural case plan, validation output, and this report now exist in the owned directory.

No final lid geometry was simulated or claimed to be tested. No printer was contacted, no print was started, no shared file was edited, no competitor/model submission was read, no subdelegation occurred, and no commit was created.

## Model identity evidence and limits

- Required parent model/provider/selector: `swe-2-1-max` on the Devin CLI model service.
- Available identity evidence is **configuration_verified only**, as stated in the worker brief. The native `subagent_general` route is permitted because the parent runtime documentation says it uses the same model as the parent.
- Backend attestation is not exposed to this worker. I therefore do **not** claim backend-attested or independently resolved model identity. I did not intentionally switch models or use another AI service.

## Input status and scope control

The report uses the permitted project inputs only: the pinned root README, `engineering/README.md`, `engineering/toolchain.json`, the parent `requirements.csv` and `assumptions.md`, and files under the shared-input snapshot. Ordinary public web research was used for engineering property/tool documentation and is cited below.

Important input limitations:

- The shared reference cup remains `not-yet-measured`; all measurement fields are null.
- The 82 mm inner opening, 58 mm bottom inner diameter, 110 mm cup height, 95 mm usable fill plane and 350 mL usable volume are provisional parent assumptions, not McCafé measurements.
- The frustum integral to the 95 mm fill plane is **351.3808 mL**, about **0.395%** above the separate 350 mL nominal assumption. The script preserves that inconsistency explicitly instead of hiding it.
- Contract temperatures, fill fractions and dimensional-error envelopes are screening assumptions; no absolute pass thresholds exist.

## Reproducible artifacts

All paths below are repository-relative.

| Artifact | Purpose | Rows/size notes |
|---|---|---:|
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/fluid_thermal_prep.py` | Documented executable Python module; standard library only; explicit inputs, equations, units and limitations in module docstring | executable, about 69 KiB |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/hydrostatic_head.csv` | Tilted-frustum quasi-static head/pressure at downstream rim and centre lid points | 60 rows |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/flow_air_scaling.csv` | Orifice/slot drinking-flow pressure scaling and air-replacement vent capacity | 93 rows |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/capillary_pressure.csv` | Capillary pressure/head sensitivity to passage size, temperature and contact angle | 160 rows |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/thermal_results.csv` | Steam/trapped-air pressure bounds, venting scale, lumped heat-loss and evaporation sensitivities | 348 rows |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/structural_thermal_inputs.csv` | Required later inputs for retention, seal, creep, heat and surface-wetting models | 11 rows |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/cfd_structural_case_plan.json` | OpenFOAM 14 capability/limits, unit conversion, flux/mass-balance, contact-angle, acceleration and future case plan | JSON |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/first_order_summary.json` | Machine-readable input echo, key numerical examples, uncertainty list and source list | JSON |
| `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/slice240-check/` | Duplicate lightweight outputs for hydrostatic integration slice sensitivity at 240 slices | 7 small files |

The final top-level SHA-256 values are:

```text
217554ca618dc7da4fa7343ff03f6c952bb23648f20d267210e0d44f12529bb0  fluid_thermal_prep.py
cdab6761e63da47f795b9515df9333ef794c6bac221cfa6676dbecc7c01f1dbb  first_order_summary.json
182ddd2038a23f2f9d34a39dd40429726575ae4b605094146553e7580235d914  cfd_structural_case_plan.json
8a6fda5f7828a45977868310a8c24626c342e5e6b90a020d7e05955c0ff6d129  capillary_pressure.csv
33c5183ba867a1aecab86afb21e9655a5f137f2120f1ec73d7e01b4ef74bff72  flow_air_scaling.csv
24dc53fafdcbcb007889c4d26078bf81645055de6991d2157f20d43373ccb80a  hydrostatic_head.csv
9fac861df1ef17aeca7f21f78046bbfde634d6574de1802a88029159ac3c9de1  structural_thermal_inputs.csv
3bb5d73d5b81991d449c6145c6682f467734aad10423931d8d240c4e6a01539b  thermal_results.csv
```

## Commands and results

Production run, using the engineering launcher as required:

```powershell
.\engineering.ps1 python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/fluid_thermal_prep.py
```

Exit code **0**. Stdout reported `wrote 7 lightweight preparation output files` and listed the seven top-level CSV/JSON outputs. The JSON-recorded runtime was **0.25343 s** in the final run; no solver was invoked.

Slice-sensitivity run:

```powershell
.\engineering.ps1 python models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/fluid_thermal_prep.py --slice-count 240 --output-dir models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/slice240-check
```

Exit code **0**; wrote the duplicate validation outputs in `slice240-check/`.

Launcher-based comparison of the default 480-slice and 240-slice hydrostatic integrations:

```text
slice_480_vs_240_max_head_diff_mm 0.00025000000000030553
slice_480_vs_240_max_pressure_diff_pa 0.0024900000000016576
hydro_cases 60
```

Exit code **0**. This checks numerical integration sensitivity only; it is not mesh or physics validation.

Final launcher-based output scan:

```text
json_parse_ok True
hydrostatic_head.csv rows 60 bad_tokens 0
flow_air_scaling.csv rows 93 bad_tokens 0
capillary_pressure.csv rows 160 bad_tokens 0
thermal_results.csv rows 348 bad_tokens 0
structural_thermal_inputs.csv rows 11 bad_tokens 0
```

Exit code **0**.

## Methods implemented in the script

1. **Quasi-static hydrostatics.** A linearly tapered circular-frustum cup is tilted about a transverse horizontal axis. A horizontal free-surface plane is found by bisection so the submerged frustum volume equals each fill volume. Static head is the vertical distance from that plane to idealised downstream-rim or centre-lid points. Waves, impact, slosh amplification, foam, cup compliance and passage protrusion are excluded.
2. **Drinking flow.** Circular and rectangular openings are treated as short orifices plus first-order laminar passage-length loss: `DeltaP = K Q^2 + R Q`, with `K = rho/[2(Cd A)^2]` and `R = shape_factor*32 mu L/(A Dh^2)`. The 2 mm passage length, `Cd=0.62` liquid and slot shape factor 1.5 are explicit screening assumptions.
3. **Air replacement.** Vent gas volumetric ingress is initially set equal to liquid volumetric removal. Warm dry-air properties at 60 C, `Cd=0.65`, and the same combined resistance model are used. Compressibility is small at the calculated pressure differences but dynamic liquid blockage is not represented.
4. **Capillarity.** Circular diameter `d` uses `DeltaP_c = 4 gamma cos(theta)/d`; a rectangular `a x b` passage uses `2 gamma cos(theta)(1/a + 1/b)`. Contact angles 40/70/90/110 degrees are sensitivity inputs, not measurements.
5. **Steam/trapped air.** Fixed-volume ideal dry air plus saturated pure-water vapour gives two bounding scenarios: cold sealing followed by heating, and hot sealing followed by cooling. Real venting, leakage, cup/lid compliance, dissolution, condensation kinetics and beverage chemistry are excluded.
6. **Heat loss.** Conduction/convection are represented only by `Qdot=UA(Tliquid-Tambient)` for `U=2/4/8 W/(m2 K)` over an approximate cup/lid area. Evaporation is a separate prescribed-rate latent-heat sensitivity, not a validated mass-transfer prediction.
7. **CFD/structural preparation.** The JSON plan records unit conversions, phase-flux and mass-balance requirements, contact-angle uncertainty, acceleration/tilt implementation checks, future OpenFOAM cases and structural/thermal input needs. No OpenFOAM case was run.

## Key first-order findings

### 1. Hydrostatic head and closed-valve/seal pressure scales

Evidence: `hydrostatic_head.csv` and `first_order_summary.json`.

Selected 90 C values from `hydrostatic_head.csv`:

| Fill | Tilt | Downstream-rim head | Downstream-rim pressure | Centre-lid head/pressure |
|---:|---:|---:|---:|---:|
| 0.80 | 45 deg | 6.304 mm | 59.695 Pa | 0 / 0 |
| 0.80 | 90 deg | 49.697 mm | 470.608 Pa | 8.697 mm / 82.354 Pa |
| 0.95 | 45 deg | 15.918 mm | 150.734 Pa | 0 / 0 |
| 0.95 | 90 deg | 57.008 mm | 539.838 Pa | 16.008 mm / 151.585 Pa |

Across the full matrix, the maximum downstream-rim static value is **57.008 mm water / 557.823 Pa** at 22 C, 0.95 fill, 90 deg tip-over; pressure is slightly lower at 90 C because density is lower. A closed valve/seal at the idealised downstream rim therefore has a first-order quasistatic scale of roughly **0.5-0.6 kPa or 50-60 mm water** at high fill tip-over, **before** dynamic slosh, acceleration, steam pressure, geometry protrusion, manufacturing tolerances or safety margins are considered.

The centre of the lid is also submerged in the horizontal high-fill cases. That matters because a vent at the wrong location can become a liquid leak path even if a rim valve remains closed.

The contract slosh acceleration alone gives a pressure scale `rho a D` of about **119-123 Pa** across the provisional 82 mm opening at 1.5 m/s², before resonance/amplification. It is the same order as static tilt heads and cannot be neglected.

For scale only, the maximum static rim pressure applied to a 10 mm diameter patch is about **0.042 N**. This is not a retention or impact load.

### 2. Drinking-opening flow scaling

Evidence: `flow_air_scaling.csv`.

At 60 C and a sensitivity flow of **5 mL/s** through a 2 mm long passage:

| Opening | Area | Mean velocity | Required pressure | Head equivalent |
|---|---:|---:|---:|---:|
| circular d3 | 7.069 mm² | 0.707 m/s | 642.232 Pa | 66.586 mm water |
| circular d4 | 12.566 mm² | 0.398 m/s | 203.206 Pa | 21.068 mm water |
| circular d6 | 28.274 mm² | 0.177 m/s | 40.139 Pa | 4.162 mm water |
| circular d8 | 50.265 mm² | 0.099 m/s | 12.700 Pa | 1.317 mm water |
| rectangular 3 x 8 mm | 24.000 mm² | 0.208 m/s | 55.996 Pa | 5.806 mm water |
| rectangular 4 x 10 mm | 40.000 mm² | 0.125 m/s | 20.154 Pa | 2.090 mm water |

At 25 mm water pressure head, the same model predicts about **3.06 mL/s** through d3, **5.45 mL/s** through d4, **12.27 mL/s** through d6 and **10.40 mL/s** through the 3 x 8 mm slot. The circular-orifice-only area required for 5 mL/s is about **18.21 mm² at 10 mm water**, **11.51 mm² at 25 mm water** and **8.14 mm² at 50 mm water**; these are scaling anchors, not thresholds.

A published controlled-flow cup example around 5-6 mL/s motivated including 5 mL/s in the broad 2/5/8 mL/s sensitivity range, but that example is not a coffee-lid benchmark; no acceptable flow rate, suction effort, jetting limit or lip-seal condition has been frozen.

### 3. Air-replacement vent scaling

Evidence: `flow_air_scaling.csv`.

For replacement of a 5 mL/s liquid flow, steady pneumatic resistance at 60 C is:

| Vent | Pressure required for 5 mL/s air | Air capacity at 50 Pa | Air capacity at 200 Pa |
|---|---:|---:|---:|
| circular d0.5 | 941.871 Pa | 0.906 mL/s | 2.116 mL/s |
| circular d1 | 58.867 Pa | 4.579 mL/s | 9.530 mL/s |
| circular d1.5 | 11.628 Pa | 10.769 mL/s | 21.922 mL/s |
| circular d2 | 3.679 Pa | 19.443 mL/s | 39.275 mL/s |
| circular d3 | 0.727 Pa | 44.234 mL/s | 88.859 mL/s |
| rectangular 1 x 5 mm | 1.935 Pa | 30.239 mL/s | 61.791 mL/s |
| rectangular 2 x 8 mm | 0.180 Pa | 99.843 mL/s | 200.853 mL/s |

This creates the central vent trade-off: sub-mm/small circular vents are pneumatically restrictive and easily dominated by wetting/blockage; larger slots reduce vacuum-lock risk but can become leak or residue paths. The calculation does not include dynamic slosh coverage, capillary hysteresis, foam, valve crack pressure or two-phase flow through the vent.

### 4. Capillary pressure versus size and contact angle

Evidence: `capillary_pressure.csv`.

At 75 C, pure-water surface tension about 63.634 mN/m, and contact angle 70 deg:

| Circular diameter | Signed capillary pressure | Magnitude as water head |
|---:|---:|---:|
| 0.2 mm | +435.282 Pa | 45.517 mm |
| 0.5 mm | +174.113 Pa | 18.207 mm |
| 1.0 mm | +87.056 Pa | 9.103 mm |
| 2.0 mm | +43.528 Pa | 4.552 mm |

At 110 deg the signs reverse with the same magnitudes; at 40 deg the 0.5 mm circular value rises to +389.972 Pa. Thus contact-angle uncertainty can change both magnitude and direction of capillary entry/retention. Wetting sub-mm crevices can draw liquid even with little hydrostatic head; non-wetting passages may resist entry only until hydrostatic/dynamic pressure exceeds their entry pressure.

Printed PETG/PLA contact angles reported in literature are process-dependent. The 40/70/90/110 degree sweep is therefore more defensible for preparation than a single nominal angle, but it is not a substitute for measurements on the actual printed surface, beverage, roughness, cleaning state and residue condition.

### 5. Steam/trapped-air pressure screening

Evidence: `thermal_results.csv` and `first_order_summary.json`.

For the fixed-volume ideal-gas/vapour bound at 0.80 fill:

| Scenario | 60 C | 75 C | 90 C |
|---|---:|---:|---:|
| cold sealed then heated, gauge | +31.482 kPa | +55.200 kPa | +91.834 kPa |
| hot sealed then cooled to 22 C, gauge | -26.570 kPa | -45.476 kPa | -73.317 kPa |

These are deliberately extreme bounds. They show why controlled pressure equalisation is necessary, but they are **not** predicted lid pressures. Real lids vent or leak, headspace may not saturate, cup/lid volume changes, vapor condenses, air dissolves, and the beverage is not pure water.

At 90 C and 0.80 fill, the calculated constant-pressure excess gas volume is **142.726 mL** at final temperature. For a 300 s heat ramp this is only **0.476 mL/s** average vent flow, far below the steady capacity of even some small dry vents. That does not close the design question because droplet dragout, liquid expansion, foam, valve hysteresis, blockage, fast transients and burn-safe discharge direction remain unresolved.

In this ideal fixed-composition model, pressure intensity is independent of headspace volume; the required vented gas volume scales with ullage. The artificial full-opening force bounds at 90 C, 0.80 fill are **484.977 N outward** when heated or **387.188 N inward** after cooling if the entire 82 mm opening saw the unvented pressure difference. Those values are intentionally unrealistic upper-bound illustrations, not structural design loads.

### 6. Heat-loss sanity scale

Evidence: `thermal_results.csv`.

The approximate frustum side + bottom + flat lid-plane area is **0.0322569 m²**. At 90 C liquid, 22 C ambient and 0.80 fill:

- `U=2/4/8 W/(m2 K)` gives conduction/external-loss sensitivities of **4.387/8.774/17.548 W**.
- For `U=4`, the liquid-only conduction-only time constant is **146.813 min** and the 30 min temperature is **77.432 C**.
- Prescribed evaporation rates of **0.1/0.5/1.0 g/min** correspond at 90 C to **3.805/19.027/38.053 W** latent heat power.
- A 0.5 g/min evaporation sensitivity has a constant-power equivalent temperature drop of **30.133 C over 30 min** for the 0.80 fill liquid mass, before accounting for falling temperature and changing evaporation.

The important heat-retention conclusion is methodological, not a performance claim: small amounts of evaporation/airflow can dominate conduction through the cup/lid. Vent and drinking-open states therefore need explicit thermal mass-loss boundary assumptions. Because the stock lid is uncharacterised and cup properties are unknown, the results cannot establish comparative heat retention.

### 7. What OpenFOAM 14 `incompressibleVoF` can and cannot establish here

Evidence: `cfd_structural_case_plan.json`.

OpenFOAM 14 documents `incompressibleVoF` as a VOF solver for two **incompressible, isothermal, immiscible** fluids with a mixture momentum equation. With exact geometry and justified inputs it can support transient macro-scale liquid/gas motion, patch-specific escaped-liquid measurements, air ingestion/glugging behaviour, and controlled design comparisons. It cannot by itself establish steam generation, evaporation/condensation, heat retention, material softening/creep, paper compliance, retention, food-contact suitability or physical McCafé fit.

Required preparation controls recorded in the JSON plan:

- **Units:** convert mm/mL inputs exactly once to SI (`350 mL = 3.5e-4 m3`, `5 mL/s = 5e-6 m3/s`), preferably using explicit OpenFOAM 14 units or verified `blockMesh` scaling. Check `checkMesh` bounding box and volume against CAD.
- **Liquid outlet flux:** `phi` alone is mixture volume flux and `rhoPhi` alone is mixture mass flux. Escaped liquid must use the phase flux, expected to be `alphaPhi.<liquid>` but explicitly verified in the generated case, integrated with outward orientation per patch. Independently compute liquid inventory from `sum(alpha.<liquid>*cellVolume)`.
- **Mass balance:** report initial/final inventory and cumulative inlet/outlet phase volume. The contract numerical screening target is error within **0.5% of initial liquid mass**, plus 5% last-two-refinements metric change; these are not physical pass thresholds.
- **Contact angle:** validate the v14-compatible contact-angle boundary condition in a minimal case before production. Use the 40/70/90/110 degree sensitivity until advancing/receding contact angles are measured for the real printed surface and beverage.
- **Static tilt:** for the sign convention in the plan, use body-frame gravity `g=(9.81 sin(theta), 0, -9.81 cos(theta)) m/s²` when positive x is the downward tilt side. Validate sign with a quiescent free-surface test.
- **Slosh acceleration:** the contract acceleration is `1.5*min(t/0.5,1)*sin(2*pi*2*t) m/s²`. OpenFOAM 14 has an `fvModels` acceleration capability driven by a velocity function whose derivative supplies acceleration, and tabulated/moving-frame alternatives exist. The exact implementation, integration constant, sign and absence of mean-velocity drift must be validated in a simple tank before a lid case.

Future CFD cases in the plan cover carry-upright, slosh-x/y, tilt-hold-45, tip-over-90, drink-30/45/60 and after-sip. They remain blocked on exact candidate geometry, measured material/fluid properties and resource allocation.

### 8. Structural/thermal inputs needed later

Evidence: `structural_thermal_inputs.csv` and `cfd_structural_case_plan.json`.

The highest-priority missing inputs are:

1. measured rim/seam/ovality/profile and wet-hot compliance;
2. actual rim-polymer friction and allowable cup crush load;
3. temperature/time-dependent printed-material modulus, creep and stress relaxation by orientation;
4. actual beverage density/viscosity/surface tension and foam/residue behaviour;
5. printed-surface contact angle/hysteresis after cleaning and contamination;
6. valve/seal crack pressure, reseat pressure and leakage area;
7. printed dimensional variability, roughness and wear at final orientation;
8. stock baseline geometry, heat loss, leakage and retention.

Material caution: an example current Polymaker PETG datasheet reports nominal Tg around 81 C, Vicat around 84 C and HDT around 78/75 C at 0.45/1.8 MPa. Those are typical datasheet values, not printed-part design allowables and not creep data. The contract's 75/90 C hot cases are therefore already in a region where PETG function cannot be assumed. PLA is only a calibration material in the shared toolchain. No hot-material or food-contact claim is made.

## Requirement traceability

| Req. | Preparation finding and exact evidence |
|---|---|
| R01 carry-spill-sip | Quasistatic downstream rim head reaches 57.008 mm/539.838 Pa at 90 C, 0.95 fill, tip-over; slosh pressure scale is another 119-123 Pa before amplification. No leakage prediction exists without geometry. Evidence: `hydrostatic_head.csv`, `capillary_pressure.csv`, `cfd_structural_case_plan.json`. |
| R02 carry-spill-vent | Centre-lid submergence appears in horizontal fills; vent pneumatic capacity and steam/vacuum bounds are quantified. Evidence: `hydrostatic_head.csv`, `flow_air_scaling.csv`, `thermal_results.csv`. |
| R03 rim-seal-leak | Hydrostatic pressure scales are available, but rim profile, ovality, wet compliance and contact pressure are missing. Evidence: `hydrostatic_head.csv`, `structural_thermal_inputs.csv` rows S01-S02. |
| R04 retention | Unvented full-opening pressure-force bounds illustrate why vented envelopes are needed; retention/friction/crush inputs remain missing. Evidence: `thermal_results.csv`, `structural_thermal_inputs.csv` rows S01-S03. |
| R05 drink-flow | Orifice/slot pressure and area scaling for 2/5/8 mL/s is now reproducible. Evidence: `flow_air_scaling.csv`. |
| R06 air-replacement | Steady air volume replacement scaling and cooling-vacuum bound show glugging/vacuum-lock sensitivities. Evidence: `flow_air_scaling.csv`, `thermal_results.csv`. |
| R07 state-transition | No mechanism exists, so actuation/discoverability was not assessed. User effort/acceptable pressure remains a required input. Evidence: `structural_thermal_inputs.csv` row S08. |
| R08 after-sip-drips | Capillary retention magnitudes are comparable to tilt heads for sub-mm passages; after-sip CFD/physical outputs are planned but not run. Evidence: `capillary_pressure.csv`, `cfd_structural_case_plan.json`. |
| R09 mouth-ergonomics | Not assessed; no mouth geometry, clearance, suction envelope or human factors acceptance threshold exists. Flow numbers are not ergonomics claims. Evidence: `flow_air_scaling.csv` notes and `structural_thermal_inputs.csv` row S08. |
| R10 aroma | Not assessed. The vent/vapor path may affect aroma but no nose opening or vapor transport geometry exists. Evidence: no direct numerical output; remaining work only in `cfd_structural_case_plan.json`. |
| R11 steam-pressure | Fixed-volume heating/cooling pressure bounds and vent-flow scales are quantified. Evidence: `thermal_results.csv`, `first_order_summary.json`. |
| R12 heat-retention | Lumped conduction and evaporation sensitivities show evaporation can dominate; no baseline comparison is possible. Evidence: `thermal_results.csv`, `structural_thermal_inputs.csv` row S10. |
| R13 hot-material | Hot creep/stress relaxation and orientation-dependent printed properties are critical missing inputs; datasheet HDT/Tg alone is insufficient. Evidence: `structural_thermal_inputs.csv` rows S03-S04. |
| R14 food-contact | Outside the calculation and explicitly unresolved; no food-contact or safe-use claim is made. Evidence: `structural_thermal_inputs.csv` row S11. |
| R15 cleanability | Small capillary passages and uninspectable crevices are residue/trapping risks; no actual geometry was assessed. Evidence: `capillary_pressure.csv`, `structural_thermal_inputs.csv` row S09. |
| R16 clogging-residue | Passage-size capillary sensitivity and beverage/foam property gaps are quantified/identified. Evidence: `capillary_pressure.csv`, `flow_air_scaling.csv`, `structural_thermal_inputs.csv` row S06. |
| R17 manufacture-a1-mini | No CAD or slicing was performed. The outputs warn that sub-mm features are sensitive with a 0.4 mm nozzle and provisional ±0.2 mm dimensional envelope. Evidence: `structural_thermal_inputs.csv` row S09; dimensions in `flow_air_scaling.csv`/`capillary_pressure.csv`. |
| R18 assembly | No assembly/BOM was assessed. Valve/seal pressure-area behaviour is identified as a future measured input. Evidence: `structural_thermal_inputs.csv` row S07. |
| R19 repeated-use | Creep, wear, cleaning and contact-angle drift are identified as necessary repeated-use inputs; no cycles test or structural claim exists. Evidence: `structural_thermal_inputs.csv` rows S03, S05, S09. |
| R20 mass-cost-endoflife | Outside this worker's fluid/thermal scope; no mass, cost or end-of-life calculation was produced. Evidence: no direct output; not claimed. |
| R21 measurement-adaptability | The script is parameterised around explicit cup dimensions, fills, temperatures, passage sizes and material properties, so measured values can replace assumptions in future runs. This is not CAD regeneration evidence. Evidence: `fluid_thermal_prep.py`, `first_order_summary.json` input echo. |
| R22 misuse-incomplete-assembly | No mechanism exists. Pressure/vacuum bounds and missing valve hysteresis show why partial closure/fail-safe leak behaviour must be a future design/physical case. Evidence: `thermal_results.csv`, `structural_thermal_inputs.csv` row S07, `cfd_structural_case_plan.json`. |

## Deviations and nonclaims

- No deviation from the no-heavy-solver, no-print, no-subdelegation or no-commit constraints.
- After the initial launcher-based production run, several incidental Git-Bash `python` one-liners were used for read-only output inspection/simple arithmetic. They wrote nothing and did not generate or alter the engineering results. Final production, slice validation, JSON/CSV scanning and slice comparison were all run through the engineering launcher.
- Output JSON files contain generation timestamps, so their exact hashes will change if regenerated. CSV numerical outputs are deterministic for unchanged inputs/settings.
- The hydrostatic model is a first-order static geometry integration, not CFD. It does not include waves, acceleration resonance, impact, cavitation, foam, flexible walls or leakage through unstated passages.
- The steam pressures are bounding idealisations and must not be used as structural design loads without venting/compliance analysis.
- The heat-loss values are sanity scales only and cannot rank a lid because baseline and mass-transfer data are missing.
- The OpenFOAM case plan has not been executed; exact boundary-condition names and acceleration implementation must be verified in a minimal installed-tool test before any candidate run.

## Remaining work / blockers

1. Measure the actual Australian McCafé medium cup, rim/seam/ovality, usable volume, wet/hot compliance and supplied baseline lid.
2. Freeze pass/fail thresholds, drinking-flow/user-effort criteria, baseline and test boundary conditions before ranking.
3. Measure candidate fluid properties for black coffee and milk beverages, including viscosity, surface tension, foam/residue behaviour and temperature dependence.
4. Measure printed-material contact angle/hysteresis, dimensional variability, thermal properties, creep/stress relaxation and orientation-dependent strength for the actual material/process.
5. Define an exact lid/valve/seal geometry and operating states before any CFD or structural case.
6. Validate OpenFOAM 14 unit conversion, phase-flux output, contact-angle boundary condition and acceleration implementation in small non-candidate cases.
7. Only then run resource-bounded mesh/time-step sensitivity and candidate cases, with liquid mass balance and separated outlet-path accounting.

## External sources

All external sources accessed 2026-12-05:

1. OpenFOAM 14 `incompressibleVoF` class reference: <https://cpp.openfoam.org/v14/classFoam_1_1solvers_1_1incompressibleVoF.html>
2. Units in OpenFOAM / `foamUnits`: <https://cfd.direct/openfoam/free-software/units/>
3. OpenFOAM v14 post-processing functionality: <https://doc.cfd.direct/openfoam/user-guide-v14/post-processing-functionality>
4. OpenFOAM 14 `alphaContactAngle` reference: <https://cpp.openfoam.org/v14/classFoam_1_1alphaContactAngleFvPatchScalarField.html>
5. OpenFOAM 14 `fv::acceleration` source/usage: <https://github.com/OpenFOAM/OpenFOAM-14/blob/master/src/fvModels/general/acceleration/acceleration.H>
6. NIST Chemistry WebBook water Antoine parameters: <https://webbook.nist.gov/cgi/cbook.cgi?ID=C7732185&Mask=4&Type=ANTOINE>
7. IAPWS R1-76(2014) surface-tension release: <https://iapws.org/public/documents/CH-L9/Surf-H2O-2014.pdf>
8. Anton Paar water density/viscosity table: <https://wiki.anton-paar.com/en/water/>
9. Graz University of Technology water physical-properties table: <https://www.tugraz.at/fileadmin/user_upload/Institute/ISW/Lehre/Downloads/Physical_Properties.pdf>
10. UPM saturated water/steam table: <http://imartinez.etsiae.upm.es/~isidoro/dat1/eSatwater.pdf>
11. Caltech capillarity notes: <http://brennen.caltech.edu/fluidbook/fluidstatics/capillarity.pdf>
12. Neutrium orifice/nozzle flow discussion: <https://neutrium.net/articles/fluid-flow/calculation-of-flow-through-nozzles-and-orifices/>
13. Controlled-flow cup model/example: <https://pmc.ncbi.nlm.nih.gov/articles/PMC8108080/>
14. Contact angles on 3D-printed PETG/PLA dental matrices: <https://www.degruyterbrill.com/document/doi/10.1515/bmt-2023-0229/html?lang=en>
15. Polymaker PolyLite PETG TDS V6.0: <https://polymaker.com/wp-content/uploads/TDS_Polymaker_PolyLite-PETG_V6.0_2026-06-09_EN.pdf>
16. Example PETG thermal-property datasheet: <https://www.vexmatech.com/assets/datasheets/fdm/PETG.pdf>
17. Experimental heat transfer above a hot drink cup: <https://hal.inrae.fr/hal-01555733>

## Owned files changed

Created or overwritten only inside `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/`:

- `fluid_thermal_prep.py`
- `fluid-thermal-prep-report.md`
- `hydrostatic_head.csv`
- `flow_air_scaling.csv`
- `capillary_pressure.csv`
- `thermal_results.csv`
- `structural_thermal_inputs.csv`
- `cfd_structural_case_plan.json`
- `first_order_summary.json`
- `slice240-check/hydrostatic_head.csv`
- `slice240-check/flow_air_scaling.csv`
- `slice240-check/capillary_pressure.csv`
- `slice240-check/thermal_results.csv`
- `slice240-check/structural_thermal_inputs.csv`
- `slice240-check/cfd_structural_case_plan.json`
- `slice240-check/first_order_summary.json`

No commit was made; parent integration ownership is unchanged.
