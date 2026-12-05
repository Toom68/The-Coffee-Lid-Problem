# Decision log — CL-1, run 20261205T072848Z-0e1409

Times are UTC on 2026-12-05. "Evidence" points to files in this run folder.

## D-01 07:31 Baseline commit

No `BENCHMARK_BASE_COMMIT` was supplied. `origin/main` (53cc8f9) has no
`benchmark/` directory, so the contract/reference/templates named by the
prompt do not exist there. `origin/setup/benchmark-protocol` tip 23b892d
descends from main, contains them, and its `benchmark/PROMPT.md` is
byte-identical to the operator-supplied prompt. Decision: base the run on
23b892d and disclose it (run.json `base_commit_note`). Risk: other runs may
have pinned a different SHA, so cohort comparability is not established.

## D-02 07:33 Work split

Parent: architecture, CAD, slicing, analytic screening, integration.
W1 research/requirements/materials/test plan; W2 OpenFOAM spout/vent;
W3 CalculiX finger retention — all local background `subagent_general`
(documented parent-model inheritance). No Devin Cloud: a cloud VM would have
to provision OpenFOAM/CalculiX/CadQuery from scratch inside the 180 min
budget, the cloud route's model-selector honouring is unverified, and the
Windows host had only ~2.9 GiB free physical RAM (WSL 7.2 GiB available) —
local lightweight agents were the cheaper compatible option.

## Architectures considered (before CAD)

| ID | Architecture | Carry state | Drink state | Retention | Main risks | Outcome |
|---|---|---|---|---|---|---|
| A | Conventional push-on dome + sip hole + pin vent (control) | open sip hole | same | friction snap bead squeezed over rim | spill through sip hole, pop-off, crushing on fitting, drips | reference only (no measured stock lid) |
| B | Rotary "360°" drink-anywhere lid (rotating top ring opens a peripheral annular gap) | gap closed by face contact | rotate to open full-circle gap | push-on bead | long face seal (leak path ∝ perimeter), large residue crevice, very large wetted perimeter | rejected: worst leak-path length and cleanability |
| C | Spring/elastomer auto-valve (duckbill or poppet opened by lip pressure, Contigo-type) | closed by spring | lip/button | push-on | needs non-printed spring + elastomer; hot creep of printed spring; clogging by foam; parts count | rejected for prototype: depends on non-printed parts and hot spring behaviour that cannot be evidenced here |
| D | **CL-1 Twist-Lock Shutter Lid**: zero-insertion-force fingers locked under the bead by a cam ring; conical self-energising seal skirt; flat print-bed deck; rotary sector shutter over an arc spout; permanently open stand-pipe vent | shutter closed, vent open | shutter rotated 50° | cam-locked hooks under bead (no squeeze-on force) | shutter face seal not leak-tight; extra twist action; wider OD; hot material | **selected** |
| E | Clamp collar gripping the neck below the bead with a threaded band | — | — | screw band | paper neck crushes under hoop clamp; thread on paper impossible | rejected at sketch level |

Selection reasons for D (as argued at selection time; (1) was later only partly
supported — see D-08/D-11): it is the only option that (1) removes the
finger snap-over force that crushes paper cups and the friction-only retention that
lets lids pop off (cam lock is positive and does not rely on the bead being
squeezed), (2) has a real carry state that blocks the main spill path while
keeping a permanent pressure-relief path (contract: a lid may not ignore
steam pressure), (3) prints with no supports from one flat face (but the hooks' bead-bearing faces are 1.3–1.8 mm unsupported overhangs, R1 F3), and (4) has
no non-printed parts. Its cost: two user actions (twist to lock, rotate
shutter), no leak-tight guarantee at the shutter, a ~103 mm OD and a wider
lip-to-slot distance than a stock lid.

## D-03 07:4x v0 → v1: deck and print orientation

v0 (commit 89e2d61) placed a recessed deck behind a raised mouth rim. Any
orientation then needs an unsupported ~80 mm ceiling or supports inside a
food-contact cavity. v1 uses a flat top that is the print-bed face; every
other feature hangs from it (body printed upside down, no supports).

## D-04 v0 → v1: shutter

The v0 deck slider needs rails on the top face, which cannot exist on the
bed face. v1 uses a separate sector shutter pivoting on a split snap pin in a
centre hole, with detent bumps and an underside sealing ridge; its top face is
its own bed face (thumb grooves are recessed).

## D-05 v0 → v1: fingers and seal

First-order cantilever strain ε ≈ 3tδ/(2L²): v0 (t 1.4, L 9, δ 1.75) gives
≈4.5 %, above PETG's ~3 % yield strain. v1 roots the fingers at the deck
underside (L 13.4, t 1.2, δ 1.5 at the cam band) → ≈1.8 % at a 10.4 mm cam
lever. Fingers reduced to 12 × 8 mm so a straight finger fits inside an 11°
cam valley (zero-insertion when unlocked).
The v0 rigid plug + short lip gave either <0.4 mm (fused) slots or ~3.6 %
lip strain; v1 replaces both with a 0.8 mm conical seal skirt hanging from the
deck (free length ~13 mm, 0.6 mm interference). Its hoop strain at full
interference (δ/r ≈ 1.4 %, ≈2.6 % at the +0.5 mm radial rim extreme) is the
skirt's main structural risk; paper expansion shares part of it.

## D-06 Worker parameter drift (disclosure)

W2/W3 were dispatched at 07:34–07:35 against the v0 checkpoint 89e2d61 and
told to import `design/params.py`. The parent edited that file to v1 at
~07:38–07:41, before workers were expected to run solvers. Each worker
report records the values its scripts actually imported; any result computed
with v0 values is labelled as such in results.csv and is not claimed to test
the exported v1 geometry.

## D-07 07:45–07:53 Slicing iteration on the seal skirt (v1 → v1.1 → v1.2)

Official A1 mini 0.20 mm Standard profile, resolved `wall_generator = classic`,
`wall_loops = 2`, outer/inner line widths 0.42/0.45 mm (slicing/*/process.full.json).

- v1 (skirt 0.8 mm): the toolpath plot first appeared to show the skirt
  missing on mid-height layers. **That plot was wrong**: my first G-code parser
  ignored Bambu's G2/G3 arc moves. Re-parsing the preserved v1 G-code with arcs
  (`scratch/probe_gcode.py`) shows a **single 0.42 mm outer-wall loop** in the
  0.8 mm skirt — still under-filled, so the change was justified, for a
  corrected reason. Preserved: `evidence/slicing/v1-superseded/` (the
  arc-blind plots are kept and labelled as superseded/incorrect).
- v1.1 (1.0 mm): one wall + gap infill (`evidence/slicing/v1.1-superseded/`).
- v1.2 (1.2 mm, root r 41.4): outer wall + inner gap-infill line on every
  inspected layer (`evidence/slicing/toolpaths_body_zoom.png`, arc-aware
  parser). Hoop strain at the tip is unchanged (set by interference/radius);
  bending stiffness and therefore contact pressure rise ~3.4× vs 0.8 mm —
  favourable for sealing, unfavourable for fitting force on a small rim. The
  inner gap-fill line is a potential porosity path (R-LEAK-07) to check on a
  printed part.
- Cam-ring grip ribs started 0.5 mm above the bed (36 "overhang" features in
  v1); fixed to start on the bed (v1.1: 0 overhang features).

## D-08 07:57 Seal-skirt interference vs. insertion force (v1.2 → v1.3)

The "zero insertion force" claim of the cam-locked fingers was falsified for
the lid as a whole by a two-ring series hoop model
(`scripts/analytic_screening.py`, rows `fit-analytic`): with 0.6 mm skirt
interference the skirt alone needs ≈54–108 N to push on (dry paper, μ 0.2–0.4)
— the cup-crushing problem the design was meant to remove. v1.3 cuts the
interference to 0.25 mm (≈22–45 N dry, ≈8–17 N wet-paper model; the earlier "11–45 N" figure in the v1.3 params comment was an arithmetic slip). Cost: across
the assumed ±0.5 mm radial rim envelope the skirt loses contact on smaller cups,
so the rim seal becomes sample-dependent: contact is lost on cups whose inner
diameter at the seal plane is *larger* than nominal (R-ATT-07, R-LEAK-06; corrected
wording per R1 F7).

Not implemented (next iteration, recorded so it is not lost): seal on the bead
**crown** with a thin downward lip, and give the hooks a ramped upper face so
the cam-lock twist itself draws the lid down and generates the seal preload.
That would make insertion genuinely near-zero and sealing independent of the
inner-diameter tolerance, but changes the FEA retention case (W3) and needs a
fresh analysis. The soft silicone O-ring variant from research.md §3 is the
other route (low hoop stiffness), conditional on a measured inner diameter.

Also corrected at this step: the cup fixture's inner wall top point used the
rim radius instead of `cup_inner_r(-1.5)`, under-reporting the v1.2 skirt
overlap at the seal plane by ~0.19 mm radially. v1.3 exports use the corrected
fixture (body ∩ cup = 55.6 mm³, consistent with a 0.25 mm × ~1.7 mm overlap
triangle round the circumference).

## D-09 08:10 W3 falsified the v1.3 retention fingers → v2.0

W3 (CalculiX, converged meshes; `review/W3-report.md`) found on v1.3:
root strain across layer lines 1.85 % (peak) / 1.66 % (detent) vs a 1.2 %
interlayer screening limit derived from Prusament's 18 MPa interlayer
adhesion — **fail** for every material/temperature because the cam imposes a
displacement; hook engagement under the bead only 0.27 mm nominal and
**negative** (-0.24 mm) on the 89 mm rim because the lobe acted below the hook
(hook moved 0.64 × lift); hook rise 0.35 mm on locking vs a 0.2 mm gap.

v2.0 changes (all in `design/params.py`):
- deck raised 8 → 16 mm above the rim crown: finger lever to the hook 18.7 mm
  (tip-load estimate 0.88 % root strain, 1.02 % at +0.2 mm thickness);
- cam band moved to the hook height (z -5.6…-3.0, lobes start on the ring's bed
  face) so the hook travels ≈1:1 with CAM_LIFT, now 1.7 mm;
- hook depth 1.3 → 1.8 mm so the locked finger face (r 45.7) stays outside the
  largest assumed bead (r 45.5); locked hook radius 43.9 → engagement
  0.6 / 1.1 / 1.6 mm on 89 / 90 / 91 mm rims (rigid estimate — superseded by
  W3b FEA: 0.18 / 0.68 / 1.18 mm, because the hook moves 0.83 × the lift);
- hook-to-bead axial gap 0.2 → 0.5 mm.

Costs: lid is 18.4 mm tall over the rim (≈72 mL extra headspace, liquid must
rise further before reaching the spout), body 27 g and ring 16 g PETG (slicer),
≈2 h total print. Rejected alternative: tangential in-plane spring arms (bending
within layers, ~1.5 % strain vs 5 % in-plane yield) — they need a 14 mm
horizontal cantilever that is an unsupported overhang in the only support-free
body orientation, i.e. a separate flat-printed latch ring (4th part).
W3 was resumed to re-run its param-driven study on v2.0 (D-10).
W2's CFD was set up on the v1.x deck height (8 mm); its results are labelled as
v1.x screening of the spout/vent principle, not of the v2.0 export.

## D-10 08:47 W3b re-run on v2.0 (CalculiX)

Root strain 0.80 % peak / 0.73 % rest (< 1.2 % screening limit, all
materials); cam force 1.18 N/finger; ring torque 0.48–0.61 N·m; hook moves
0.83 × lift → engagement 0.18 / 0.68 / 1.18 mm on 89 / 90 / 91 mm assumed rims
(fails 0.5 mm at 89 mm; worst print stack 0.32 mm at 90 mm); hook rise
0.34–0.38 mm vs 0.5 mm gap; pull-off to the across-layer limit 10.7 N/finger at
22 °C. W3b also found a CalculiX output-frequency bug that made all v1.3
pull-off crossing loads unconservative (two-point interpolation); fixed for v2.0.
Not iterated further: closing the 89 mm gap needs either more lift (which
the whole-band bound shows pushes root strain to ~2 %) or a measured, narrower
rim envelope. Left as a recorded failure (R-ATT-07).

## D-11 09:00 Parent drink-45 on v2.0 and review R1 dispositions

Parent ran `cfd_run.sh drink-45 1.0 drink-45_fill0.8_h1.0_v2.0 0.8 3.5 2`
(exit 0, 484 s, 160 MB): hold-mean spout flow 0.167 mL/s per mm depth vs
0.39 on the 8 mm deck — the v2.0 deck raise traded drinking onset/flow for
finger strain. Not iterated (budget).

R1 (`review/R1-review.md`, 2 critical / 7 major / 3 minor) dispositions:
- F1 hot set, F2 engagement, F3 hook overhang, F4 snap pin, F5 drinking
  geometry, F6 tip-over two-path leakage, F7 seal direction, F8 lock vs lid
  spin, F9 CFD evidence, F10 shutter gap film, F12 PP modulus/first-layer lift:
  **accepted as open findings**; none is resolved by geometry in this run.
  Coupon tests C1–C3 and T7/T8/T13 additions were added to
  physical-test-plan.md.
- F11 stale documents: corrected in report.md, decisions.md (D-08 direction,
  D-09 engagement, selection wording), assumptions.md, ASSEMBLY.md (spout
  area 103 mm²), requirements.csv (shutter/15° wording), research.md (v0 note),
  analytic labels (now use the params revision).
- **Errata not edited, to keep the hash recorded by W2/W3b
  (`88d32ca6…e8217`) valid:** `design/params.py` docstring says "REVISION v1"
  (the `REVISION` constant is "v2.0"); inline comments quote v1 numbers
  (46.9/48.1/48.4/46.6/50.8/6.2/44.1/13.4, "~11-45 N", "18.5 mm lever",
  "hook ~1:1"). The computed v2.0 values are 47.4/48.6/48.9/46.9/51.3/14.2/
  43.9/21.0, 22–45 N dry, 18.7 mm lever, hook 0.83:1 (FEA). Code values, not
  comments, are authoritative.
