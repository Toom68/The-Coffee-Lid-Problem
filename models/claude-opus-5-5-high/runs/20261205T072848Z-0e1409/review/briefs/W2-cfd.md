# W2 — OpenFOAM 14 two-phase screening of CL-1 spout/vent behaviour

Read `review/briefs/common-header.md` first (same folder); it is part of this brief.

Deadline: return by **2026-12-05T09:05Z**. One heavy solver job at a time,
2 threads, ≤1.5 GiB RAM. This is one of the run's two heavy-solver slots.

## Owned write paths (RR-relative)
- `RR/cases/cfd/` (compact case inputs: system/, constant/, 0/ dictionaries, mesh scripts)
- `RR/scripts/cfd_*.py`, `RR/scripts/cfd_*.sh`
- `RR/evidence/cfd/` (curated logs, CSV time series, PNG plots, convergence tables)
- `RR/scratch/cfd/` (time directories, meshes — git-ignored)
- `RR/review/W2-report.md`

## Model to build (state its limits honestly)
A **2D planar** (one cell thick, `empty` front/back) section through the cup
axis in the x–z plane containing the spout (+x) and the vent (−x), using the
CL-1 parameters from `RR/design/params.py` (import it; do not copy numbers by
hand). Domain: cup interior (tapered wall from top ID 84.4 at z=0 to floor ID
56 at z=−108; mm in CAD → **metres in OpenFOAM**, check and log the
conversion), the lid underside (plug region down to the seal-lip plane treated
as wall — the rim seal is idealised closed and that must be stated), the deck
with the spout slot gap (5 mm radial, centred r=36) and the vent gap (1.2 mm
at r=30 with 6 mm stand-pipe below the deck), and an **open air region above
the lid** (e.g. 40 mm tall, wider than the cup) whose outer boundaries are
atmospheric (`prghTotalPressure`/`inletOutlet` for alpha and U, as in current
tutorials). 2D slot/vent gaps per unit depth exaggerate the vent area relative
to a real round hole; report this and give a 3D-equivalent scaling only as an
analytical estimate.

Use `foamRun` with `incompressibleVoF` (OpenFOAM 14; see
`$FOAM_TUTORIALS/incompressibleVoF/` — e.g. `sloshingTank2D` for solid-body
mesh motion, `damBreakLaminar` for basics). Fluids: water at 60 °C as default
coffee surrogate (ρ≈983 kg/m³, ν≈4.7e-7 m²/s, σ≈0.066 N/m — cite source, e.g.
standard property tables; state values used), air ρ≈1.06, ν≈1.9e-5. Contact
angle: run nominal 70° on lid walls if feasible via `constantAlphaContactAngle`;
note uncertainty. Laminar. Gravity fixed (0 −9.81 0 in x–y if you map z→y);
tilt and slosh are imposed by **solid-body mesh motion** (rotation about an
axis through the rim on the spout side for drinking/tilt; tabulated linear
displacement for slosh, x(t) from double-integrating the contract acceleration
a=1.5·min(t/0.5,1)·sin(4πt) m/s²).

## Cases (priority order; run what fits, record the rest as not_run)
1. **drink-45 (open)**: fill 0.8 (fill fraction of the frustum volume below
   z=0 — compute and log the initial liquid height and volume), tilt 0→45°
   over 2 s, hold up to 5 s (cut short if time-limited; state actual sim time).
   Spout open, vent open. Output time series: liquid volumetric flow out of the
   spout (count only liquid leaving the cup through the spout face, i.e.
   positive outward alpha·phi, accumulated separately from any return), air
   inflow through spout and vent, cup headspace pressure (probe), and escaped
   liquid volume; mass balance (initial liquid − in cup − escaped) error %.
   Characterise jetting/glugging qualitatively from flow-rate oscillation.
2. **carry-slosh-x (closed)**: spout face replaced by wall (slider closed,
   idealised), vent open; fill 0.95 (adverse) and 0.8 if time. 10 s or as far
   as time allows. Metric: liquid escaping through the vent (cumulative
   outward liquid flux) and peak rate.
3. **tip-over (closed)**: rotate 0→90° in 0.5 s, hold; fill 0.8. Liquid escaping
   via vent.
4. If time: drink-30 and drink-60.

## Numerical quality
- At least two mesh levels for case 1 (e.g. base cell ≈1.0 mm and ≈0.7 mm in the
  lid region) and report the change in mean spout flow rate during the hold
  (target <5 % between last two levels; report honestly if unmet).
- maxCo ~0.5, maxAlphaCo ~0.5; report actual. Run `checkMesh` and keep its log.
- Report liquid-volume conservation error (% of initial).

## Deliverables
`RR/scripts/cfd_build_case.py` (param-driven mesh/case generation),
`RR/scripts/cfd_run.sh`, `RR/scripts/cfd_extract.py`, compact case dictionaries in
`RR/cases/cfd/<case>/`, `RR/evidence/cfd/summary.csv` with columns
`case_id,operating_state,fill_fraction,temperature_c,mesh_level,sim_time_s,metric,value,unit,mass_balance_err_pct,status,notes`,
plots in `RR/evidence/cfd/`, logs, and `RR/review/W2-report.md`.
Keep committed evidence small (<5 MB total). Record exact commands, exit codes,
OpenFOAM version string from the log header, and wall-clock time.
