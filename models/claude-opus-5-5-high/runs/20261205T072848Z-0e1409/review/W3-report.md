# W3 report: CalculiX screening of CL-1 cam-locked finger retention

**Outcome: completed (screening). The finger design fails the screening checks.**
L1 and L2 ran and reached mesh convergence (<0.5 % on force, root strain and
engagement). L3 was done analytically only; the CalculiX plate check is `not_run`.
The model found three problems with the current params:
1. When locked, the strain across the layer lines at the finger root is above the
   cited interlayer allowable.
2. The hook engagement under the bead is below the 0.5 mm criterion for the
   nominal and minimum assumed rims.
3. The hook tip rises more than the 0.2 mm design gap below the bead.

None of the three is a contract pass/fail: no absolute thresholds exist, and the
comparisons use a screening material allowable.

**Model identity.** Devin CLI background `subagent_general`, which inherits the
parent model (claude-opus-5-5-high). Evidence level: configuration_verified only.
No backend attestation. I spawned no subagents and called no other AI services.

**Geometry basis.** The brief was written against params v0 (16 fingers, 9 mm).
During this task `RR/design/params.py` moved to v1, then v1.2, then v1.3. All
decks import params; none of the numbers are hand-copied. I rebuilt every deck
from v1.3 (sha256 `f05459e6…620ff`, see `evidence/fea/params_used.txt`). Apart
from the header comment, all 13 decks that were run are byte-identical to the
rebuild, so the finger geometry did not change between v1 and v1.3.

v1 geometry used:
- 12 fingers, each 8.0 mm wide × 1.2 mm thick.
- Root clamped at the deck underside (z = +6.4); foot at z = −7.0; free length 13.4 mm.
- Hook: depth 1.3 mm, height 1.6 mm, top at z = −3.2. Inner radius 45.6 mm at rest.
- Cam band from z = −6.0 to −2.5. Lobe radius 46.6 mm, CAM_LIFT 1.5 mm, detent 0.15 mm.
- Cam ramp 4°, twist 15°.

The brief's v0 width formula does not apply because v1 sets FINGER_W directly.
Curvature was **modelled**, not neglected: the arc sagitta is 0.168 mm, and the
curved finger is +1.4 % stiffer than the flat comparator.

## Model (stated assumptions)
- **Elements:** C3D20R structured hexes from my own generator. The gmsh Python
  module is not installed in the launcher env, so the brief's gmsh option was not
  used.
- **Analysis:** NLGEOM throughout, three steps:
  1. Peak lift 1.5 mm (lobe edge).
  2. Detent rest at 1.35 mm.
  3. Pull-off.
- **Material:** linear-elastic isotropic, printed straight (FINGER_FREE_FLARE = 0).
  The root is fully clamped, so deck compliance is neglected and the root strain
  is conservative.
- **Hook and bump shape:** the hook is full width, rectangular and has no fillet.
  The ring bump is a 0.8 × 1.0 rectangle; the CAD uses a chamfer.
- **Cam contact (`line`, primary case):** a rigid vertical frictionless lobe,
  prescribed as u_r = −lift on the band's bottom edge (z = −6.0), using a
  cylindrical *TRANSFORM. This is the self-consistent contact for a straight lobe
  on a cantilever: the check found 0.000 mm penetration of the rest of the band
  into the lobe in all runs.
- **Cam contact (`band`, bounding case):** the whole 3.5 mm band is forced to the
  lobe radius, i.e. zero rotation.
- **L2 load:** the bead reaction is applied as uniform pressure acting
  **downward** on a 0.30 mm strip of the hook's top face. This is the EB-estimated
  locked engagement; the `band` case uses 0.75 mm. The brief said "upward". In the
  lid frame, pulling the lid off makes the bead press down on the hook's upper
  face, so I applied it downward.
- **Not modelled:** the bead itself (no paper, no crushing), and any contact
  between the hook and the bead.
- **Strain sampling:** strains are extrapolated from Gauss points to element
  corners. This matches ccx's .frd nodal values (e.g. m3 szz 43.259 vs 43.257 MPa).
- **Strain metrics reported:**
  - `ezz_root_beamfit`: a linear fit of max ezz over z ∈ [root−4, root−1]
    evaluated at the root. It is mesh-robust and excludes the clamp singularity.
  - `offclamp` peak: excludes 1 mm next to the clamp.
  - `all` peak: singular at the clamp edge.

## Materials (`evidence/fea/materials.json`)

| | E 22 °C | Yield | Across-layer allowable | Other |
|---|---|---|---|---|
| **PETG** | 1500 MPa | 47 MPa; 5.1 % elongation at yield | Interlayer adhesion 18±4 MPa | Source: Prusament PETG TDS v1.1, printed coupons (published); HDT 68 °C (trend) |
| **PP-H** | 1300 MPa | 31 MPa (Schmidt+Bartl, bulk); strain at yield 6 % (MCAM datasheet, bulk) | — | Bulk values, not printed filament |

- **PETG z knock-down:** 18/47 = **0.38**, derived from the published values and
  applied to bending across the layer lines at the root. The across-layer
  allowable strain is 18/1500 = 1.2 %.
- **PETG E vs temperature:** ratios 0.80 at 60 °C and 0.40 at 75 °C are
  **assumed**. They rest on a cited trend only: HDT 68 °C, and DMA Tg(E′) 80.7 °C
  in Polymers 2024 16(21):3018.
- **PP E vs temperature:** ratios 0.55 at 60 °C and 0.35 at 90 °C are **assumed**
  (trend: HDT 60–65 °C).
- **PP z knock-down:** 0.5, **assumed**.
- **Strength vs temperature:** assumed to scale with E for both materials.
- **Poisson's ratio:** 0.38 (PETG) and 0.42 (PP), **assumed**.
- **PCTG:** not used.

## Results (simulated unless labelled; PETG 22 °C, curved, line contact, m3)

**L1, lock:**
- **Cam radial force per finger:** 4.44 N at peak lift, 4.00 N at detent rest.
  - Euler-Bernoulli (analytical, a = 12.4 mm) gives 4.08 / 3.67 N.
  - The flat FE comparator gives 4.38 N, +7 % vs EB. Likely causes: stiffening by
    the hook and bump, and plate/clamp Poisson effects.
- **Root strain across layers (`ezz_root_beamfit`):** 1.85 % peak, 1.66 % rest.
  - EB gives 1.76 / 1.58 %; the flat FE gives 1.75 / 1.57 %.
  - Root szz is 29.3 MPa at peak (off-clamp).
  - Against the 1.2 % / 18 MPa across-layer allowable this is **fail** (screening).
  - Against the in-plane yield of 5.1 % it is below (inconclusive).
  - The singular clamp-edge peak is 2.14 %.
- **Hook engagement under the bead at detent rest:**

  | Assumed rim OD | Engagement (mm) | Status (0.5 mm criterion) |
  |---|---|---|
  | 89 mm | −0.235 (no engagement at all) | fail |
  | 90 mm | 0.265 | fail |
  | 91 mm | 0.765 | inconclusive |

  At peak lift the nominal-rim engagement is 0.357 mm.
- **Why engagement is short:** the lobe acts below the hook, so the top inner edge
  of the hook travels only 0.64 × lift (0.865 mm at 1.35 mm lift).
  `HOOK_INNER_R_LOCKED = REST − CAM_LIFT` (44.1) assumes rigid translation and is
  not achieved; the simulated value is 44.735 mm.
- **Hook rise:** finger rotation lifts the hook's top inner edge by **+0.353 mm**
  (rest) or 0.398 mm (peak). The design gap below the assumed bead is 0.2 mm, so
  locking produces about 0.15 mm axial interference with the bead. That contact is
  not modelled; it would load the paper bead or resist locking. Status: fail.
- **Ring torque to lock** (analytical, from the simulated F; T = N·F·(μ+tanα)·R,
  μ = 0.2/0.3/0.4 assumed, R = 46.6 mm, tanα = 1.5/(46.6·rad 4°) = 0.447):

  | Case | Torque, μ 0.2 / 0.3 / 0.4 (N·m) |
  |---|---|
  | PETG 22 °C | 1.64 / 1.89 / 2.14 |
  | Brief's variant, ramp over the full 15° twist (tanα 0.123) | 0.80 / 1.05 / 1.30 |
  | PETG 75 °C | 0.66–0.86 |
  | PP 90 °C | 0.51–0.66 |
  | Friction-only holding on the lobe flat (PETG 22 °C) | 0.45–0.89 |
  | Band bound | 14.2–18.5 |

  The simplified formula leaves out the 1/(1−μ tanα) factor.
- **Ring hoop tension:** about 8.5 N (analytical), negligible.
- **Band bounding case (m3):** F 38.5 N per finger, root strain 5.8 %, engagement
  0.75 mm at rim 90. Holding the band rotation-free is far stiffer; this would only
  apply if the lobe forced the finger to translate.

**L1 vs temperature (m2):** the case is displacement-controlled, so strain is the
same at every temperature (1.85 %) and force scales with E:

| Material | 22 °C | 60 °C | 75 °C | 90 °C |
|---|---|---|---|---|
| PETG force at peak lift (N) | 4.46 | 3.57 | 1.78 | — |
| PP force at peak lift (N) | 3.94 | 2.17 | — | 1.38 |

The across-layer allowable also scales with E (assumed), so every
material/temperature combination is a z-allowable fail.

**L2, pull-off while locked (per finger; lid total = ×12):**

| Criterion | Load at which it is reached |
|---|---|
| (a) across-layer z-allowable | Already exceeded at P = 0 → retention **0** under this criterion |
| (a′) in-plane yield 5.1 %, off-clamp, PETG 22 °C | 115.1 N (m1) / 119.0 N (m2) → about 1.38–1.43 kN lid total |
| (a′) in-plane yield at the hook-root corner, PETG 22 °C | 127–131 N |
| (a′) in-plane yield, PETG 75 °C | 47.7 N |
| (a′) in-plane yield, PP 90 °C | 47.5 N |
| (a′) in-plane yield, PETG 60 °C / PP 22 °C / PP 60 °C | Not reached (>60 N) |
| (b) engagement < 0.5 mm, rim 89 and 90 | Already at P = 0 → **0 N** |
| (b) engagement < 0.5 mm, rim 91 | Not reached up to 200 N |

- The m1→m2 change in the in-plane yield crossing is 3.4 %. The P = 200 N run was
  done at m1/m2 only, for time.
- Under load the hook rotates inward: engagement at rim 90 rises from 0.265 to
  0.48 mm at 60 N.
- Root ezz rises from 1.66 % to 3.42 % at 60 N.
- The band reaction rises from 4.0 to 19.4 N, so the finger never leaves the lobe.
- The hook-corner strain crosses the 1.2 % z-allowable at 14–22 N. This value is
  mesh-dependent (sharp re-entrant corner, singular): inconclusive. Add a fillet.
- The paper bead is not modelled and almost certainly governs the real retention.

**Print error** (analytical scaling of the m3 result):
- Thickness ±0.2 mm → rest force 2.31 / 6.35 N; root strain 1.39 / 1.94 %. Both
  are z-allowable fails.
- Hook radius and lobe errors of ±0.2 mm stacked together → engagement at rim 90
  ranges from −0.06 to 0.59 mm.

**L3, deck (analytical only):** clamped circular plate, a = 40.2 mm (seal-skirt
root inner face), t = 1.6 mm. Holes and shutter are ignored.

| Material / temperature | Centre deflection at ±2 kPa | at ±20 kPa |
|---|---|---|
| PETG 22 °C | 0.136 mm | 1.36 mm |
| PETG 75 °C | 0.34 mm | 3.41 mm |
| PP 90 °C | 0.43 mm | 4.33 mm |

The edge bending stress is 0.95 / 9.5 MPa. At 20 kPa the deflection is more than
0.5 t, so small-deflection theory overestimates it.

**Design guidance for the parent (analytical, PETG 22 °C):**
- Reaching 0.5 mm engagement on the 89 mm rim needs 1.6 mm of hook travel.
- The deflection that keeps the root at the 1.2 % z-allowable is:

  | Contact point | t = 0.8 mm | t = 1.0 mm | t = 1.2 mm |
  |---|---|---|---|
  | At hook top (a = 9.6 mm) | 0.92 mm | 0.74 mm | 0.61 mm |
  | At band line (a = 12.4 mm) | 1.54 mm | 1.23 mm | 1.03 mm |

- With line contact the hook moves only 0.64 × lift, so the hook travel needed
  for the 89 mm rim cannot be reached within the z-allowable using any printable
  thickness in this orientation.
- Options:
  1. Measure the real rim and narrow the 89–91 mm envelope.
  2. Reduce the rest clearance and accept a small snap force.
  3. Bend in the layer plane, e.g. tangential spring arms, so the 5.1 % in-plane
     yield applies instead of 1.2 %.
  4. Use a longer lever.
  5. Fillet the hook root and fix the hook-top/bead gap (it needs at least
     0.4 mm plus tolerance).

## Mesh sensitivity (`evidence/fea/mesh_convergence.csv`)
Element size h = 0.8 / 0.5 / 0.32 mm (259 / 715 / 3298 elements). Change between
the last two levels:

| Metric | Change m2→m3 | Status |
|---|---|---|
| Cam force | −0.32 % | converged |
| `ezz_root_beamfit` | +0.14 % | converged |
| Engagement | 0.00 % | converged |
| Hook rise | −0.13 % | converged |
| L2 root ezz at 60 N | +0.28 % | converged |
| Off-clamp peak strain (L1) | +2.0 % | converged |
| Clamp-edge peak | +2.8 % | singular |
| Hook-corner peak | +25–34 % | singular, not converged |

Band case: force −1.3 %, root strain −1.3 %. The material sweep ran at m2; for
PETG 22 °C the m2→m3 difference is <0.5 % on F, root strain and engagement. This
is a static analysis, so there is no time-step sensitivity. The fixed increments
(0.2 / 0.5 / 0.05) converged in 2–3 iterations each (.sta files).

## Commands (all from the repo root through `wsl --distribution Ubuntu-24.04 --exec coffee-engineering …`)
- `python RR/scripts/fea_build.py` → exit 0. It also ran with
  `--out …/decks_check` to recheck params v1.3; exit 0, and that directory was
  deleted afterwards.
- `bash RR/scripts/fea_run.sh <jobs>`: all 13 jobs finished with exit 0, no
  errors or warnings in the ccx logs. CalculiX 2.21, OMP 2 threads.
  - m1: 7 s; m2: 24–33 s; m3: 4.0–4.3 min.
  - Peak RSS 694 MB (curved-band m3). Free memory before each job was about 6.9 GB.
  - Details in `evidence/fea/run_log.csv`.
- `bash RR/scripts/fea_queue_p200.sh` → exit 0.
- `python RR/scripts/fea_extract.py` → exit 0 (911 summary rows, 13 jobs).
- **Deviation:** to free time I stopped my first batch with `pkill -f fea_run.sh;
  pkill -x ccx`. The partial curved-band m3 run was discarded and re-run; the m3
  material sweep was replaced by m2. `pkill -x ccx` acts on every ccx in the
  distro. Afterwards no ccx was running, and the parent's foamRun/CAD processes
  were untouched.
- **Clock note:** the WSL clock reads about 4.5 min ahead of the Windows `date -u`.

## What the model cannot establish
- Paper bead compliance or crushing strength, and wet or hot paper behaviour.
  The bead likely governs retention and the real engagement.
- Real cup dimensions: the rim range 89–91 mm and the bead underside at z = −3.0
  are assumptions.
- Hook-to-bead contact, including the predicted 0.15 mm interference.
- Creep or stress relaxation at temperature. A permanently deflected finger at
  60–90 °C will relax and lose cam force and engagement; the thermal-hold case is
  not modelled.
- Friction (μ is assumed) and the detent breakaway torque.
- Print anisotropy beyond a single knock-down factor: Z modulus assumed equal to
  XY, the interlayer value comes from Prusa's in-house method, and the PP z
  knock-down is assumed.
- Temperature-dependent moduli above 22 °C (assumed), Poisson's ratios (assumed),
  and bulk-vs-printed PP differences.
- Cyclic/fatigue use, repeated locking, and plastic strain (the model is linear
  elastic only).
- Fillets, real bump chamfer, roof/deck compliance (clamped root), and the
  hook-corner singularity.

## Files written
- `RR/scripts/fea_build.py`, `fea_run.sh`, `fea_extract.py`, `fea_queue_p200.sh`
- `RR/cases/fea/README.md`; decks `curved-line_PETG22_m1.inp`,
  `curved-line_PETG22_m2.inp`, `curved-band_PETG22_m2.inp`
- `RR/evidence/fea/`:
  - `summary.csv`, `mesh_convergence.csv`, `L2_criteria.json`, `L2curve_*.csv`
  - `extract_*.json`, `materials.json`, `params_used.txt`, `run_log.csv`
  - `L1_force_vs_T.png`, `L2_PETG22_curves.png`
  - `sta/*.sta`, `sta/*.ccx_tail.log`
- `RR/scratch/fea/` (git-ignored, ~156 MB): all decks, .dat/.frd results, per-job logs.
- `RR/review/W3-report.md` (this file).

**Remaining work:**
- CalculiX plate check for L3.
- Contact model of hook against bead (with a bead stiffness), and an
  elastic-plastic or creep material.
- L2 at P = 200 N on m3.
- Re-run after any change to the finger params. The decks regenerate from params.

**Elapsed:** about 07:35–08:10Z on the Windows clock, about 35 min.

---

# W3b addendum: params v2.0 re-run (2026-12-05, about 08:12–08:55Z Windows clock)

**Outcome: completed, with partial items labelled below.** Model identity and route
are unchanged: `subagent_general`, configuration_verified, no backend attestation.

**Params.** `RR/design/params.py` REVISION v2.0, sha256
`88d32ca65369152451acf9df75121bb85469205c73fd174ef6e421eac50e8217` (also in
`evidence/fea/params_used.txt`, next to the v1.3 hash). The checkpoint commit is
742b0abf per the coordinator. The finger geometry was imported from params:
- Root at z = 14.4, foot at z = −6.6, free length 21.0 mm.
- Hook depth 1.8 mm, top at z = −3.5, inner radius 45.6 mm.
- Finger radii 47.4 / 48.6 mm.
- Cam band from z = −5.6 to −3.0; lobe radius 46.9 mm; lift 1.7 mm; detent 0.15 mm.

**Model.** Same as v1.3: C3D20R, NLGEOM, steps of peak lift, detent rest and
pull-off. The pull-off ramp now goes to 200 N per finger in 10 N steps; the soft
materials use an 80 N ramp. All v2.0 outputs carry the `v2.0_` prefix or the
`_v2.0` suffix. `summary.csv` has a new `revision` column: the 911 existing rows
are v1.3 and 768 rows are v2.0.

**Cam contact.** In v2.0 the cam band covers the hook. A rigid *vertical* lobe
still touches a deflecting cantilever only at the band's lowest edge
(z = −5.6). In the `line` case, the penetration check finds 0 mm of the rest of
the band entering the lobe, so `line` stays the self-consistent primary case.
`band` (the whole band forced to the lobe radius, giving 1:1 hook motion as the
redesign intended) is reported as a bound.

## Results, v2.0 (PETG 22 °C, curved finger, line contact; m3 unless noted)

**L1, lock:**
- **Cam force per finger:** 1.18 N at peak lift, 1.08 N at rest.
  - Euler-Bernoulli (a = 20 mm) gives 1.10 / 1.00 N.
  - The flat FE comparator (m2) gives 1.16 N.
- **Root strain across layers:** 0.80 % at peak, 0.73 % at rest.
  - Euler-Bernoulli gives 0.765 %; flat FE 0.74 %. Root szz is 13.0 MPa.
  - This is **below the 1.2 % / 18 MPa limit** (status inconclusive; no pass is
    claimed).
  - With ±0.2 mm thickness the rest strain is 0.61 / 0.85 %, still below.
  - The clamp-edge peak is 0.94 %.
  - Every material and temperature gives 0.79–0.80 % (displacement-controlled).
- **Hook engagement at detent rest:**

  | Assumed rim OD | Engagement (mm) | Status (0.5 mm criterion) |
  |---|---|---|
  | 89 mm | 0.18 | fail |
  | 90 mm | 0.68 | inconclusive |
  | 91 mm | 1.18 | inconclusive |

  At peak lift the nominal rim gives 0.80 mm. With line contact the hook top edge
  travels 0.83 × lift (1.28 mm at 1.55 mm), not 1:1.
- **Engagement with print error:**
  - Worst stack (hook radius +0.2, lift −0.2): 89 mm rim −0.18, 90 mm rim 0.32
    (fail), 91 mm rim 0.82.
  - Favourable stack: 0.55 / 1.05 / 1.55 mm.
- **Hook rise:** +0.338 mm at rest and +0.377 mm at peak, against the 0.5 mm gap.
  That leaves 0.12–0.16 mm of margin, before any z print error.
- **Ring torque** (analytical, from the simulated force; tanα = 0.519 for the 4°
  ramp; μ assumed):

  | Case | Torque, μ 0.2 / 0.3 / 0.4 (N·m) |
  |---|---|
  | PETG 22 °C, ramp over 4° | 0.48 / 0.54 / 0.61 |
  | Brief's ramp over the full 15° twist | 0.23 / 0.29 / 0.36 |
  | Holding torque on the lobe flat | 0.12–0.24 |
  | `band` bound (m2) | 2.66–3.40 |

  Ring hoop tension is 2.3 N.
- **Force at peak lift vs temperature (m2, N per finger):**

  | Material | 22 °C | 60 °C | 75 °C | 90 °C |
  |---|---|---|---|---|
  | PETG | 1.18 | 0.95 | 0.47 | — |
  | PP | 1.04 | 0.57 | — | 0.36 |

  Torque scales with force, e.g. PP 90 °C at μ 0.3 is 0.17 N·m.
- **`band` bound (m2):** force 6.57 N, root strain 1.96 % (fail against 1.2 %).
  Engagement 0.45 / 0.95 / 1.45 mm; rise 0.08 mm. A 1:1 lobe would push the root
  over the across-layer limit again.

**L2, pull-off while locked.** Incremental results come from the m2 re-run with
the corrected .dat output.

| Case | Root across-layer 1.2 % | Hook-corner 1.2 % (singular) | In-plane yield (hook corner) |
|---|---|---|---|
| PETG 22 °C | **10.7 N/finger** (about 128 N lid, ×12) | 16.8 N | 78.8 N |
| PETG 75 °C (P80 run) | 4.3 N | 6.7 N | 31.5 N |
| PP 90 °C (P80 run) | 3.3 N | 5.4 N | 30.8 N |

- Root strain is strongly nonlinear in load: 0.73 % at rest, 1.17 % at 10 N,
  2.61 % at 60 N, 4.5 % at 200 N.
- Engagement grows with load because the hook rotates inward (90 mm rim:
  0.68 → 1.32 mm at 200 N).
- The finger never leaves the lobe; the band reaction reaches 100 N at 200 N.
- The 89 mm rim is already below 0.5 mm at zero load.
- Paper bead strength is not modelled and probably governs.

**Correction (also affects the v1.3 results above).** In ccx 2.21, the step's
`*NODE FILE` / `*EL FILE` FREQUENCY also controls the .dat prints. Step 3 used
FREQUENCY = 20, so only P = 0 and P = P_ref reached the .dat. **Every v1.3 L2
crossing load, and the v2.0 m3 / PETG 60 / PP 22 / PP 60 crossings, are 2-point
linear interpolations, which are unconservative.**
- Example, PETG 22 °C m2: the root across-layer crossing is 24.9 N by 2-point
  interpolation but 10.7 N with increments. The in-plane yield crossing is 84.8 N
  vs 78.8 N.
- The 2-point values are kept in `L2_criteria_v2.0_2point-interp.json`, and their
  summary rows (v2.0) carry a WARNING note.
- The v1.3 L1 results and the L2 end-point values are unaffected.
- The v1.3 statements that "L2 retention = 0 under the across-layer and
  engagement criteria" also stand, since those were exceeded at P = 0.

**Mesh sensitivity (m2 → m3, `mesh_convergence_v2.0.csv`):**

| Metric | Change |
|---|---|
| Force | −0.21 % |
| Root strain | +0.33 % |
| Engagement | 0.00 % |
| Rise | −0.10 % |
| Peak strain away from the clamp | +1.35 % |
| Clamp-edge peak | +1.6 % |
| L2 at 200 N: force / root ezz / engagement | +1.1 % / +0.5 % / 0.0 % |
| Hook-corner peak | +33 % to +59 % (singular sharp corner, not converged) |

The hook-corner numbers above are therefore indicative only. A fillet is needed
before they mean anything.

**Partial / not run:**
- `v2.0_curved-band_PETG22_m3` was killed for time (rc 143, no results); `band`
  is m2 only.
- The original 200 N pull-off for PETG 75 °C and PP 60 °C diverged with fixed
  increments (rc 201, step-3 output lost).
- PP 90 °C at 200 N stalled and I killed it (rc 143). Its L1 results were kept
  from the step-1/2 output.
- All three were re-run at P_ref = 80 N: rc 0. PETG 75 °C and PP 90 °C were re-run
  with incremental output; PP 60 °C at 80 N is 2-point only.
- No m3 incremental L2 run.
- L3 is unchanged (analytical; the deck span is the same).

**Commands:**
- `python RR/scripts/fea_build.py` (v2.0 decks) → 0
- `bash RR/scripts/fea_run.sh …` (13 v2.0 jobs) → 0 except PETG75_m2 201,
  PP60_m2 201, PP90_m2 143, band_m3 143
- `bash RR/scripts/fea_queue_v2p80.sh` → 0
- Re-runs of `v2.0_curved-line_PETG22_m2`, `…PETG75_m2_P80`, `…PP90_m2_P80` → 0
- `python RR/scripts/fea_extract.py` → 0

Peak RSS was 1.03 GB (m3, 25 k nodes), about 6.8 GB free before each job. An m3
job takes 8.7 min; m2 jobs take 45–57 s. I killed only my own ccx PIDs, by
explicit PID.

**Implications for the parent (v2.0):**
1. The locked root strain now sits below the across-layer limit (0.73–0.85 %
   including ±0.2 mm thickness).
2. The 89 mm assumed rim still gets only 0.18 mm engagement, because a vertical
   lobe moves the hook about 0.83:1.
3. The worst print stack drops the nominal rim to 0.32 mm.
4. Under pull-off the root reaches 1.2 % at about 11 N per finger (about 130 N for
   the lid). At 75–90 °C (assumed moduli) this falls to 3–4 N per finger (about
   40–50 N for the lid).
5. Hook-rise margin is 0.12 mm.

**New v2.0 files:**
- Scripts: `scripts/fea_queue_v2p80.sh`; `fea_build.py` and `fea_extract.py`
  updated (revision-aware, v1.3 rows preserved).
- `evidence/fea/`:
  - `extract_v2.0_*.json`, `L2curve_v2.0_*.csv`
  - `L2_criteria_v2.0.json`, `L2_criteria_v2.0_2point-interp.json`
  - `mesh_convergence_v2.0.csv`
  - `L1_force_vs_T_v2.0.png`, `L2_PETG22_curves_v2.0.png`
  - `sta/v2.0_*`
  - `summary.csv` (revision column), `params_used.txt`, `run_log.csv` (appended)
- Scratch: `scratch/fea/v2.0_*`, decks in `scratch/fea/decks/`, and backups
  (`summary_v1.3_backup.csv`, `fea_extract_v1.3_backup.py`, `patch_extract_v2.py`).

**Elapsed (W3b):** about 08:12–08:50Z on the Windows clock.
