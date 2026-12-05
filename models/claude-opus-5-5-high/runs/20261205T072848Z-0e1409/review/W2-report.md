# W2 report — OpenFOAM 14 two-phase 2D screening of CL-1 spout/vent

## Outcome: **inconclusive** (partial screening, completed within budget)
**Why inconclusive:**
- No contract pass thresholds exist.
- The model is 2D, so the vent area is exaggerated about 25× relative to the spout.
- `RR/design/params.py` was revised **four times while the runs were queued**
  (v1 → v1.2 → v1.3 → v2.0). The builder imports params.py live, so different cases
  used different lid revisions (table below).
- The drink-45 mesh study is therefore **confounded** by a small geometry change
  (details under Numerical quality).

All results are **simulated** (2D OpenFOAM) unless marked analytical or assumed.

| case (tag) | params rev | deck top z | lid inner r at seal | built at (WSL UTC) |
|---|---|---|---|---|
| drink-45_fill0.8_h1.0 | v1 | 8.0 | 41.145 | 07:49 |
| carry-slosh-x_fill0.95_h1.0 | v1.2 | 8.0 | 40.745 | 07:59 |
| drink-45_fill0.8_h0.7 | v1.3 | 8.0 | 40.395 | 08:07 |
| tip-over_fill0.8_h1.0 | v2.0 | 16.0 | 40.395 | 08:33 |
| drink-60_fill0.8_h1.0 | v2.0 | 16.0 | 40.395 | 08:43 |

Spout (r 35.0–39.4), vent (1.2 mm at r=-30, 6 mm stand-pipe, 1.4 mm wall), lid inner
radius at the deck (40.2) and the cup fixture were identical in all revisions. The full
geometry for each case is in `RR/cases/cfd/<tag>/case_meta.json`.

**Parent action:** for a consistent set, freeze params.py (or snapshot it) and re-run
with `RR/scripts/cfd_chain.sh`.

## Model identity
Worker W2 ran as Devin CLI background `subagent_general`. The docs say this
inherits the parent model (claude-opus-5-5-high). Evidence level: configuration_verified
only. The backend build is not exposed, so there is no backend attestation. No other AI
service, model route or subagent was used.

## Geometry used (imported live from `RR/design/params.py`; values below are v1)
The case builder reads params.py at build time, so each case used whichever revision was
current then (table above). In v2.0 the deck top is z=16 (underside 14.4, stand-pipe
bottom 8.4) and the lid outer radius is 51.3. The v1 values were:
- Flat deck: top z=8.0, underside 6.4.
- No raised mouth rim.
- Conical seal skirt: inner face r=40.2 at the deck, r=41.145 at the seal plane z=-6.5.
- Spout slot r=35.0–39.4 (4.4 mm radial).
- Vent: 1.2 mm at r=-30 with a 6 mm stand-pipe (bottom z=0.4) and a 1.4 mm pipe wall
  (VENT_PIPE_OD 4.0).
- Lid outer radius 50.8 (RING_OD_R).

The cup is the parent's ASSUMED fixture (top ID 84.4, floor ID 56, height 108). It is not
a measured McCafé value.

- **2D planar** x–z section (OpenFOAM x–y), one 1 mm-thick cell layer, `empty` front and
  back. **All flows and volumes are per 1 mm of depth.**
- Units: CAD mm → OpenFOAM m via `convertToMeters 0.001`. checkMesh bounding box
  (-0.0588 -0.108 0)–(0.0588 0.048 0.001) m confirms this
  (`RR/evidence/cfd/*_checkMesh.log`).
- Idealisations:
  - Rim seal closed: the wall runs along the skirt inner face down to the seal plane.
  - The 0.2 mm ledge between the cup wall (41.345) and the skirt inner face (41.145) at
    z=-6.5 is dropped. The lower cup taper runs from the exact floor radius 28 to 41.145.
  - Flat deck.
  - Spout chamfer, shutter and stop ribs are not modelled.
  - The closed shutter is the spout replaced by wall.
  - Open air box 117.6 mm wide and 40 mm above the deck. Its outer edges are
    `prghTotalPressure` / `pressureInletOutletVelocity` / `inletOutlet`, and the region
    below deck level outside r=50.8 is also atmospheric.
- Fill: fraction of the 3D frustum volume below z=0 (423.7 mL, analytical).
  - Fill 0.8 → 339.0 mL 3D, liquid height 92.08 mm above the floor (surface z=-15.92 mm).
  - Fill 0.95 → 402.5 mL, surface z=-3.83 mm.
  - In 2D the same height is used. Simulated initial liquid is 6.2917 mL per mm depth
    (fill 0.8) and 7.2183 mL per mm depth (fill 0.95), with cell-wise initialisation.
- Fluids: water at 60 °C as the coffee surrogate. ρ=983.2 kg/m³, ν=4.74e-7 m²/s,
  σ=0.0662 N/m. Air at 60 °C: ρ=1.06 kg/m³, ν=1.90e-5 m²/s.
  - These are published standard-table values (Incropera *Fundamentals of Heat and Mass
    Transfer* Tables A.4/A.6; IAPWS surface-tension release), quoted from memory and not
    re-verified online in this run.
  - Contact angle 70° on all walls (`contactAngle`, theta0 70, limit gradient) is
    ASSUMED. The real PETG/paper wetting is unknown.
- Laminar. Gravity fixed at (0,-9.81,0). Motion is solid-body `sixDoFMotion` with
  tabulated translation and rotation:
  - Drink: rotation about z through (45, 8) mm, the lid top edge above the rim on the
    spout side. Linear ramp 0→-θ over 2 s, then hold.
  - Slosh: x(t) is the double integral of a=1.5·min(t/0.5,1)·sin(4πt). Amplitude
    -9.48…+10.31 mm, with no net drift at the sampled times.
  - Tip-over: rotation about the floor edge on the vent side (-28,-108) mm, 0→+90° in
    0.5 s, vent side down, then hold (no table impact modelled).
- Solver settings: maxCo 0.5, maxAlphaCo 0.5, MULES with interfaceCompression, PISO
  with 3 correctors. Run on 2 MPI ranks.
- Flux accounting:
  - Oriented plane faceZones at deck mid-thickness in the spout and vent channels
    (`createZones`, type plane, include closest).
  - Liquid out = Σmax(alphaPhi,0) = (sum + sumMag)/2, computed per face each step and
    accumulated separately from the return flow.
  - Air in = (sumMag − sum)/2 of alphaPhiAir = phi − alphaPhi.water.
  - Escaped = liquid in the air zone plus cumulative liquid out of the atmosphere patch.
  - Mass balance error = (V0 − V_cup − escaped)/V0.

## Results (simulated, 2D, per 1 mm depth, water at 60 °C, θ=70°)
The full table is `RR/evidence/cfd/summary.csv`. Every row has status **inconclusive**
because no pass threshold exists.

### 1. drink-45, spout and vent open, fill 0.8 (case priority 1)
Run: tag `drink-45_fill0.8_h1.0`, params v1, 14 855 cells, sim time 3.5 s (2 s ramp +
1.5 s hold; the brief asked for 5 s, cut for time).

| quantity | value |
|---|---|
| initial liquid V0 | 6.2917 mL/mm |
| first liquid out of spout | t = 1.379 s (tilt ≈ 31°) |
| peak spout liquid outflow | 0.988 mL/s per mm, at the end of the ramp (t≈2.0 s) |
| mean spout liquid outflow over the hold (2.0–3.5 s) | **0.392 mL/s per mm** (CV 0.78) |
| outflow at t = 3.5 s | ≈0.08 mL/s per mm, still decaying |
| cumulative spout liquid out | 0.869 mL/mm (13.8 % of V0) |
| cumulative air in via vent | 1.123 mL/mm |
| cumulative air in via spout | 0.0136 mL/mm |
| escaped liquid (outside the cup) | 0.849 mL/mm |
| headspace probe (-20, 0) mm, gauge | min -3.5 Pa (transient at the ramp stop); -1.0 to -0.2 Pa while pouring; +0.4 Pa at the end |
| mass-balance error | 0.0052 % (target < 0.5 %) |
| maxCo | 0.558 max, 0.50 at the 99th percentile |
| maxAlphaCo | 0.378 |
| wall clock / steps | 585 s, 15 891 steps |

- **Flow behaviour.** Flow rises smoothly during the ramp. During the hold it decays as
  the free surface falls toward the spout lip, so at 45° only about 14 % of the liquid
  is delivered before the flow dies out.
- **No glugging or jetting.** There is no periodic flow oscillation. The FFT "dominant
  frequency" of 0.667 Hz equals 1/(hold window), i.e. the decay trend, not glugging. No
  jetting was seen.
- **The vent does the venting.** Air enters almost entirely through the vent: air in via
  the vent (1.123 mL/mm) is more than 80× the air in via the spout (0.0136 mL/mm). In 2D
  the vent tracks the liquid outflow 1:1, so headspace suction stays ≤ 3.5 Pa.

### 1b. drink-45, finer mesh h = 0.7
Run: tag `drink-45_fill0.8_h0.7`, **params v1.3**, 29 494 cells, 3.5 s, 1569 s wall
clock, 21 981 steps.

| quantity | value |
|---|---|
| V0 | 6.2170 mL/mm |
| first liquid out | 1.372 s |
| peak | 1.013 mL/s per mm |
| hold mean | **0.399 mL/s per mm** (CV 0.76) |
| cumulative spout out | 0.863 mL/mm (13.9 % of V0) |
| cumulative air in via vent | 1.111 mL/mm |
| cumulative air in via spout | 0.0161 mL/mm |
| headspace p min | -5.3 Pa |
| mass-balance error | 0.0091 % |
| maxCo (max / 99th percentile) | 0.879 / 0.50 |
| maxAlphaCo | 0.810 (occasional spikes above the 0.5 target) |

### 2. carry-slosh-x, spout closed, vent open, fill 0.95 (case priority 2)
Run: tag `carry-slosh-x_fill0.95_h1.0`, params v1.2, 14 708 cells, **3.0 s of the 10 s**
case. Wall clock 499 s.

| quantity | value |
|---|---|
| V0 | 7.2183 mL/mm |
| vent liquid escape, cumulative | 2.1e-15 mL/mm (numerical zero) |
| vent liquid escape, peak rate | 5.9e-15 mL/s per mm (numerical zero) |
| escaped total | ≈0 |
| air in via vent | 0.0026 mL/mm |
| mass-balance error | 0.0009 % |

- **Headspace pressure.** The probe shows intermittent spikes from -100 to -717 Pa and
  +60 Pa, starting at about 0.55 s.
  - The probe was wetted (alpha reached 1). Slosh waves hit the lid underside: the free
    surface is only 10 mm below the deck underside at this fill.
  - So the spikes are wave impact or sealed-pocket transients. With incompressible air,
    pocket pressures are not physical in magnitude. Treat them as qualitative only.
- **Numerics.** maxCo had one start-up spike of 2.08 (99th percentile 0.53). maxAlphaCo
  had a start-up spike of 1.56.
- Fill 0.8 was not_run.

### 3. tip-over, spout closed, fill 0.8 (case priority 3)
Run: tag `tip-over_fill0.8_h1.0`, **params v2.0** (deck z=16), 15 367 cells. Rotation
0→90° in 0.5 s with the vent side down, hold to 1.5 s (1.0 s hold, not the 10 s case).
Wall clock 477 s.

| quantity | value |
|---|---|
| V0 | 6.2284 mL/mm |
| vent liquid escape | 2.5e-16 mL/mm (numerical zero within 1.5 s) |
| escaped total | ≈0 |
| air in via vent | 0.008 mL/mm |
| headspace probe | -391 to +542 Pa (the probe ends up under the liquid head when the cup lies on its side) |
| mass-balance error | 0.0004 % |
| maxCo / maxAlphaCo | 0.68 / 0.51 |

- **Interpretation.** With the spout closed, the only opening is the 1.2 mm 2D vent
  channel. Liquid can leave only if air enters through the same channel (counter-current
  flow). Capillary pressure σ/(w/2) ≈ 110 Pa (analytical) and the incompressible air
  suppress this within the 1 s simulated.
- This is **not** evidence of tip-over tightness. Real air compressibility, the 3D round
  vent, the rim seal (idealised closed here), shutter leakage and longer holds are not
  represented.

### 4. drink-60 and drink-30 (case priority 4)
Run: tag `drink-60_fill0.8_h1.0`, **params v2.0** (deck z=16), 15 399 cells, 3.5 s
(2 s ramp to 60° + 1.5 s hold). Wall clock 692 s, 18 948 steps.

| quantity | value |
|---|---|
| V0 | 6.2284 mL/mm |
| first liquid out | 1.296 s |
| peak | 1.546 mL/s per mm |
| hold mean (2.0–3.5 s) | **0.893 mL/s per mm** (CV 0.46) |
| cumulative spout out | 1.911 mL/mm (30.7 % of V0) |
| cumulative air in via vent | 2.250 mL/mm |
| cumulative air in via spout | 0.0039 mL/mm |
| headspace p | -2.8 to +0.5 Pa |
| vent liquid out | 0 |
| mass-balance error | 0.0035 % |
| maxCo / maxAlphaCo | 0.558 / 0.381 |

- Flow again decays during the hold. There is no glug oscillation; the "dominant
  frequency" is the window artefact again.
- Comparison with drink-45 is **confounded** by the v1 → v2.0 geometry change (deck
  raised 8 mm, so the headspace and stand-pipe position differ).

drink-30 was not_run.

### Not run
- carry-slosh-x at fill 0.8
- carry-slosh-y
- tilt-hold
- after-sip
- thermal-hold
- drink-30
- other temperatures (22/75/90 °C)
- contact-angle sensitivity

## 2D → 3D caveat and analytical 3D-equivalent estimates (analytical, NOT simulated)
- **Vent area exaggeration.** In 2D the vent-to-spout open-area ratio is 1.2/4.4 = 0.273.
  In 3D it is (π/4·1.2² = 1.131 mm²)/(arc slot 0.1·π·(39.4²−35²) = 102.8 mm²) = 0.0110.
  So the 2D model overstates relative vent area by about **25×**. It therefore strongly
  under-predicts headspace suction and spout glugging.
- **Crude 3D spout flow.** Multiplying q2D by the slot chord (23.4 mm) assumes the centre
  section is representative across the whole chord, which overestimates. For drink-45
  this gives ≈ 0.392×23.4 ≈ **9 mL/s** hold mean and ≈ 0.988×23.4 ≈ **23 mL/s** peak.
  These are analytical extrapolations, not validated.
- **3D vent suction.** The vent must pass air at the liquid outflow rate. Assuming
  orifice Cd=0.6 (generic assumption), Δp ≈ ½ρ_air(Q/(Cd·A))².
  - At 9 mL/s: v ≈ 8 m/s through 1.131 mm², Δp ≈ 0.1 kPa.
  - At 23 mL/s: Δp ≈ 0.6 kPa.
  - These are comparable to or larger than the ~0.1–0.2 kPa hydrostatic head driving the
    spout (10–20 mm of water).
  - Inference (analytical, unverified): in 3D the single 1.2 mm vent is likely to
    throttle pouring and allow air ingress through the spout (glugging) at high flow
    rates. A 3D or measured test is needed.

## Deviations
- params.py changed to v1 during the task. The brief text described v0 (deck z=4,
  mouth rim). v1 was used throughout.
- Solver runs used a Linux-native work dir `/tmp/w2cfd/<tag>` (WSL, outside the repo),
  because per-step function-object output to /mnt/c was slow. Logs, postProcessing and
  dictionaries were copied back to `RR/scratch/cfd/<tag>/`. Only `/tmp` and the owned
  paths were written.
- Drink hold was shortened from 5 s to 1.5 s (sim end 3.5 s). Slosh was run for 3 s of
  10 s. These cuts were for time.
- `fieldMinMax` is not in OpenFOAM 14 and was dropped. `select` keywords are replaced by
  `faceZone`/`cellZone`/`patch` entries, per OF-14 syntax.
- A 1-cell-thick 2D model cannot represent the chord-wise extent of the spout, the
  round vent or 3D slosh modes.
- Air is incompressible in `incompressibleVoF`. Sealed air pockets therefore give
  unphysically stiff pressure transients.

## Numerical quality
- **checkMesh.** "Mesh OK" for every case (all-hex, 2D). Max aspect ratio about 4.85,
  max skewness ≤ 0.31. Logs: `RR/evidence/cfd/<tag>_checkMesh.log`.
- **Mass balance.** Liquid-volume conservation error was ≤ 0.0091 % of initial in every
  run, well inside the < 0.5 % target.
- **Zone-flux cross-check.** V0 − V_cup compared with net zone flux agrees to within
  0.053 %. The residual comes from liquid held above the mid-deck flux plane.
- **Courant numbers.** maxCo/maxAlphaCo targets were 0.5. The 99th-percentile maxCo was
  0.50–0.53, with transient spikes up to 0.88 (drink h0.7) and 2.08 (slosh start-up).
  maxAlphaCo peaked at 0.81 (h0.7) and 1.56 (slosh start-up).
- **Mesh sensitivity (drink-45, h 1.0 vs 0.7 mm).** Only two levels were run, so there is
  no Richardson estimate. The pair is **confounded**: the coarse run used params v1 and
  the fine run v1.3, a 0.75 mm smaller lid inner radius at the seal plane, which changes
  V0 by -1.2 %. Results are in `RR/evidence/cfd/mesh_convergence_drink45.csv`:

  | metric | change h1.0 → h0.7 | vs 5 % target |
  |---|---|---|
  | hold-mean spout liquid flow | +1.77 % | within |
  | cumulative spout liquid out | -0.71 % | within |
  | spout-out fraction of V0 | +0.48 % | within |
  | peak flow | +2.53 % | within |
  | first-liquid time | -0.52 % | within |
  | vent air in | -1.10 % | within |
  | spout air in | +18 % | **not met** (small quantity) |
  | headspace p min | -51 % | **not met** (ramp-stop transient) |

  The primary metric is within the 5 % target, but this cannot be claimed as converged
  because of the geometry confound and the short hold.
- **Time-step sensitivity.** Not run separately: adaptive Co-limited stepping only, with
  dt about 1e-4 to 4e-4 s.
- **Resources.** Peak RSS per process (from `/usr/bin/time -v` over mpirun) was
  157–171 MiB, well under the 1.5 GiB cap. Each run used 2 MPI ranks, one heavy job at a
  time, sequentially.

## Commands (repo root, Windows Git-Bash; each via `wsl --distribution Ubuntu-24.04 --exec coffee-engineering …`)
- `bash RR/scripts/cfd_chain.sh`. It runs `RR/scripts/cfd_run.sh <case> <h> <tag> <fill> <end> 2`,
  which does build (python `cfd_build_case.py`) → blockMesh → createZones → checkMesh →
  decomposePar → `/usr/bin/time -v mpirun -np 2 foamRun -parallel`.
- `bash RR/scripts/cfd_chain2.sh` (drink-60, starts after the chain finishes).
- `python RR/scripts/cfd_extract.py <tags…>`.
- Exit codes are listed per case in `RR/evidence/cfd/<tag>_exitcodes.log`.
- OpenFOAM version from the log header: `Version: 14`, `Build: 14-a4867fc914c1`.
- Exploration helpers: `RR/scripts/cfd_explore.sh` and `cfd_explore2.sh`. They only read
  tutorials and source.

## Elapsed time
- Worker elapsed: about 75 min, from 07:35Z to 08:50Z Windows host time.
- Solver wall clock (WSL clock): 585 s + 499 s + 1569 s + 477 s + 692 s ≈ 64 min.
- All runs finished before the 09:05Z deadline. No run was killed, so
  `cfd_salvage.sh` was not used.

## Uncertainties
- 2D section (vent area ×25 relative to the spout; no chord-wise or 3D slosh).
- Incompressible air.
- Contact angle 70° assumed.
- Fluid properties quoted from tables and not re-verified.
- The rim seal is idealised closed. Seal leakage is therefore not assessed, and W-seal
  results from other workers must cover it.
- Linear tilt ramp, which gives an impulsive start and stop. The ramp-stop pressure
  transient is a model artefact of that ramp.
- The tip-over table impact is not modelled.
- Short holds.
- Geometry revision drift between cases.
- The WSL clock ran about 4.5 min ahead of the Windows host clock. Timestamps in the logs
  are WSL time, and wall_s values come from the WSL clock.

## Remaining work
- Freeze params, then re-run all cases on one revision with ≥ 3 mesh levels and the full
  5 s hold and 10 s slosh/tip-over durations.
- Run drink-30 and slosh fill 0.8.
- Build a 3D (or axisymmetric-corrected) model with the round vent to test the
  analytical vent-throttling and glugging concern.
- Add air compressibility (`compressibleVoF`) for sealed-pocket and tip-over cases.
- Contact-angle and temperature sweeps.
- Validate with measured prototypes.

## Files written (all owned paths)
- Scripts:
  - `RR/scripts/cfd_build_case.py`
  - `RR/scripts/cfd_run.sh`
  - `RR/scripts/cfd_chain.sh`
  - `RR/scripts/cfd_chain2.sh`
  - `RR/scripts/cfd_extract.py`
  - `RR/scripts/cfd_convergence.py`
  - `RR/scripts/cfd_explore.sh`
  - `RR/scripts/cfd_explore2.sh`
  - `RR/scripts/cfd_salvage.sh` (unused)
- Case dictionaries: `RR/cases/cfd/<tag>/` (system, constant, 0, case_meta.json), one
  per tag above.
- Evidence in `RR/evidence/cfd/`:
  - `summary.csv`
  - `mesh_convergence_drink45.csv`
  - per tag: `<tag>_timeseries.csv` (5 ms resampled), `<tag>.png`, `<tag>_metrics.json`,
    and `<tag>_{checkMesh,blockMesh,createZones,build,exitcodes,start,end}.log`,
    `<tag>_foamRun_headtail.log`
  - total about 1.2 MB
- Scratch: `RR/scratch/cfd/<tag>/` (full logs, postProcessing) and
  `RR/scratch/cfd/chain.log`.
- Outside the repo: WSL `/tmp/w2cfd/<tag>` solver work dirs (not cleaned, so they can be
  inspected).
- No git operations. params.py and shared files were not edited.
