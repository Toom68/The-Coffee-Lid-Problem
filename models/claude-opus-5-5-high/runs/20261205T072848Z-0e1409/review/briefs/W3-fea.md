# W3 — CalculiX structural screening of the CL-1 cam-locked finger retention

Read `review/briefs/common-header.md` first (same folder); it is part of this brief.

Deadline: return by **2026-12-05T09:05Z**. One heavy solver job at a time,
2 threads (`OMP_NUM_THREADS=2`), ≤1.5 GiB RAM. This is one of the run's two
heavy-solver slots.

## Owned write paths (RR-relative)
- `RR/cases/fea/` (compact .inp decks, gmsh .geo scripts)
- `RR/scripts/fea_*.py`, `RR/scripts/fea_*.sh`
- `RR/evidence/fea/` (curated .dat/.sta extracts, CSV, PNG plots)
- `RR/scratch/fea/` (meshes, .frd — git-ignored)
- `RR/review/W3-report.md`

## Geometry (import `RR/design/params.py`; do not hand-copy numbers)
One retention finger as a 3D solid: root at the underside of the roof
(z = −ROOF? use z=0 crown, roof thickness ROOF_T above), free length
FINGER_LEN, thickness SKIRT_T, width = (π·(CUP_RIM_OD+2·SKIRT_CLEAR+SKIRT_T) −
FINGER_N·FINGER_SLOT)/FINGER_N (compute and log), slight curvature may be
neglected (state it). Hook at the tip protruding inward HOOK_DEPTH, axial height
HOOK_H. In the unlocked rest state the tip is flared outward FINGER_FREE_FLARE
(model as an initially straight finger whose root is clamped, and apply the
cam action as a prescribed inward displacement CAM_LIFT at the cam contact band
near the tip; state the assumption that the as-printed finger is straight and
the flare is achieved by geometry — or model the flared geometry if simple).

## Load cases
L1 **Lock (cam push)**: prescribed inward radial displacement CAM_LIFT at the
   cam contact band, NLGEOM. Output: reaction force per finger (N), max
   principal strain and von Mises stress at the root, vs. temperature.
   Convert to ring locking torque: T = N_fingers · F · (μ + tan(ramp angle)) · R,
   with μ = 0.2–0.4 (assumed range) and ramp angle from CAM_LIFT over the
   ring rotation CAM_TWIST_DEG at radius R; report the band.
L2 **Retention (pull-off while locked)**: finger tip radially supported by the
   ring (prescribed radial position at lock), axial upward load on the hook's
   upper face from the bead (distributed). Find axial load per finger at which
   (a) max strain reaches the material yield strain or (b) the hook rotates so
   its inner engagement falls below 0.5 mm. Report total lid retention = 16 ×.
   Paper bead crushing is NOT modelled (state it; the bead is likely weaker).
L3 **Squeeze/thermal**: optional — deck plate (1.6 mm, ~80 mm span, clamped edge
   approx.) under ±2 kPa and ±20 kPa uniform pressure (analytical plate formula
   plus a CalculiX check if time) — deflection at centre.

## Materials (screening, isotropic linear-elastic or simple elastic-plastic)
PETG at 22, 60 and 75 °C, and one hot-candidate (PP homopolymer or PCTG —
choose one with published temperature-dependent modulus) at 22/60/90 °C. Use
cited published values (manufacturer TDS or literature DMA curves); if a
temperature-dependent modulus is not published, give a cited trend and mark the
value `assumed`. Account for print orientation: fingers are vertical in the
print (z-axis) so bending stress acts **across layer lines** at the root —
apply a z-direction strength knock-down (cite a source; typical 0.5–0.8 of
in-plane) and state it.

## Numerical quality
Two or three mesh levels (C3D10 quadratic tets via gmsh, or C3D20R hexes);
report reaction force and peak strain change between the last two (<5 % target).
Sanity check L1 against Euler-Bernoulli cantilever F = 3EIδ/L³ (state
differences due to hook/clamp position). Run CalculiX from an explicit case
dir: `cd RR/scratch/fea/<case> && ccx -i <job>` through the launcher; check
the .sta for convergence; keep exit codes.

## Deliverables
`RR/scripts/fea_build.py`, `RR/scripts/fea_run.sh`, `RR/scripts/fea_extract.py`,
decks in `RR/cases/fea/`, `RR/evidence/fea/summary.csv` with columns
`case_id,material,temperature_c,mesh_level,metric,value,unit,status,notes`,
plots, logs and `RR/review/W3-report.md`, including a list of what the model
cannot establish (paper bead compliance, wet paper, creep at temperature,
friction uncertainty, anisotropy).
