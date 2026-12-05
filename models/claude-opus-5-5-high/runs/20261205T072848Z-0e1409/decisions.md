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

Selection reasons for D: it is the only option that (1) removes the
fitting force that crushes paper cups and the friction-only retention that
lets lids pop off (cam lock is positive and does not rely on the bead being
squeezed), (2) has a real carry state that blocks the main spill path while
keeping a permanent pressure-relief path (contract: a lid may not ignore
steam pressure), (3) prints with no supports from one flat face, and (4) has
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
