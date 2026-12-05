# R1 — independent same-model failure review of CL-1 v2.0

**Outcome: completed.** Read-only review. No solver jobs were run. One quick
analytical check script was run.

**Reviewer identity.** Devin CLI background `subagent_general`, which per the docs
inherits the parent model (claude-opus-5-5-high). Evidence level is
configuration_verified only; the backend build is not exposed, so there is no
backend attestation. I spawned no subagents and called no other AI services.

**Time.** 08:48Z to 08:58Z (Windows `date -u`), about 10 min.

## What I reviewed

All paths below are relative to RR.

- **Geometry:** `design/params.py` (REVISION v2.0, sha256 `88d32ca6…8217`; this equals
  the W3b hash, so params did not change during the review).
- **Code:** `design/cl1_cad.py`, `scripts/analytic_screening.py` (header only).
- **Decisions and requirements:** `decisions.md`, `assumptions.md`,
  `research.md` §3–5, `requirements.csv`.
- **CAD and assembly:** `exports/ASSEMBLY.md`, `evidence/cad/cad_report.json`,
  `evidence/cad/section_views.png`.
- **Analytic and slicing:** `evidence/analytic/analytic_results.csv`
  (written 08:51Z), `slicing/slice_inspection.csv`.
- **CFD:** `evidence/cfd/summary.csv` and `mesh_convergence_drink45.csv`.
  - The last CFD file was written 08:49Z. All 5 W2 cases had finished.
- **Worker reports:** `review/W2-report.md` (08:49Z, final) and
  `review/W3-report.md` (08:47Z, including the W3b v2.0 addendum).
- **Test plan:** `physical-test-plan.md` (headings only).
- **Not inspected:** the slicing PNGs (time).

## Reviewer calculations (analytical, on the ASSUMED fixture)

- **Script:** `scratch/r1/r1_checks.py`.
- **Command:** `wsl --distribution Ubuntu-24.04 --exec coffee-engineering python
  models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scratch/r1/r1_checks.py`.
- **Exit codes:** the first run exited 1 (a format-string bug in my print statement).
  The rerun exited 0.

**Results (all analytical):**

- **Derived radii match `ASSEMBLY.md` and `cad_report.json`.** Finger 47.4/48.6,
  ring valley 48.9, lobe 46.9, ring OD 51.3, ring top z 14.2, locked hook 43.9,
  finger free length 21.0. The inline comments in `params.py` are stale (see F11).
- **Rigid hook engagement** on 89/90/91 mm rims: 0.6/1.1/1.6 mm. This matches
  `decisions.md` D-09, but W3's FEA gives far less (F2).
- **Finger Euler-Bernoulli (EB) root strain** at 1.7 mm lift: 0.875 % at an
  18.7 mm lever, 0.765 % at 20 mm. This agrees with D-09 and W3.
- **Spout area** = 102.84 mm². This agrees with `cad_report.json` and the analytic
  file. `ASSEMBLY.md` and R-FLOW-06 say "≈98 mm²" (F11).
- **Lid headspace above the rim** = π·40.2²·14.4 = 73.1 mL. So the analytic file
  is computed on v2.0 params, even though every row is labelled `CL-1-v1` /
  `params-v1` and one note says "8 mm-high lid" (F11).
- **Shutter split snap pin.** Each half is 2.1 mm thick and must close 0.3 mm to
  pass the barb (Ø6.6) through the Ø6.0 hole. EB root strain is 20 % at the
  barb lever (2.15 mm) and 8.2 % at the pin-tip lever (3.4 mm). The axial play
  under the deck is 0.15 mm (F4).
- **Capillary rise in the 0.4 mm shutter-to-deck gap:** 11.7 mm at θ = 70°;
  none (−6 mm) at θ = 100° (F10).
- **Vent Bond number** ρgR²/σ = 0.053, far below the ~0.84 hold-off limit for an
  inverted tube. On its own the 1.2 mm bore holds liquid back; it drains only if
  air can enter by a second path (F6).
- **3D quasi-static tilt geometry.** Cup frustum plus the lid headspace inside the
  skirt to z = 14.4; capacity 423.8 mL. Tilt angles in degrees:

| fill | spout inlet first wetted | liquid reaches spout exit (deck top) | vent-side-down: stand-pipe inlet submerged | vent-side-down: vent exit below free surface |
|---|---|---|---|---|
| 0.5 | 58.5 | 58.5 | 63.5 | 66.5 |
| 0.8 | 39.0 | 39.5 | 40.5 | 48.5 |
| 0.95 | 25.0 | 26.5 | 22.5 | 33.5 |

Cross-check: W2's 2D v2.0 drink-60 case first passes liquid at t = 1.296 s, which
is ≈38.9° on its 2 s ramp. That agrees with the 39° above for fill 0.8.

## Findings (max 12)

### F1 — CRITICAL — No evidenced material can hold the locked geometry at hot-service temperature, and the zero-insertion margin is much smaller than plausible permanent set

**Requirements:** R-HEAT-03, R-HEAT-04, R-HEAT-05, R-ATT-01, R-ATT-03, R-ATT-08.

**Evidence:**
- `research.md` §3: PLA/PETG HDT at 0.45 MPa is ≤ 69 °C; PCTG is 71–76 °C and
  not on the A1 mini list. No creep data exist at 60–90 °C.
- `evidence/analytic/analytic_results.csv` R-HEAT-01: the deck outer surface
  reaches 77.5–87.1 °C at 90 °C liquid.
- `review/W3-report.md` W3b: the locked root strain is a *displacement-imposed*
  0.73–0.85 %. Pull-off reaches the 1.2 % limit at 4.3 N/finger at PETG 75 °C
  and 3.3 N/finger at PP 90 °C (both with assumed moduli).
- `params.py`: `HOOK_INNER_R_REST = 45.6` leaves only 0.1 mm clearance at the
  91 mm rim.

**What is wrong:**
- The fingers sit 30 min at or above Tg while held 1.7 mm inward. Any stress
  relaxation becomes permanent inward set.
- A set of only 0.1/1.7 ≈ 6 % of the cam lift removes the zero-insertion
  clearance on a 91 mm rim. A set of 0.6/1.7 ≈ 35 % removes it on a 90 mm rim.
  After one hot fill the next fit would therefore be a snap-over: the
  cup-crushing behaviour CL-1 was chosen to avoid.
- Retention at 75–90 °C (3–4 N/finger) is a third or less of the 22 °C value.
- A1 mini materials with HDT ≥ 90 °C are "Not Recommended". The selected design
  therefore has no evidenced material for the contract's 75/90 °C cases.

**Cheapest settling test:**
1. Print one PETG finger coupon.
2. Clamp its tip 1.7 mm inward in a jig.
3. Immerse it in 90 °C water for 30 min.
4. Release it and measure the residual set (caliper or feeler) at 1 min and 24 h.
5. Then do T13 on a full lid and add "finger rest radius after unlock" to the T13
   measurement list (it is not there now).

### F2 — CRITICAL — Retention engagement under the bead is marginal or negative, and the run's headline numbers use the rigid value

**Requirements:** R-ATT-03, R-ATT-07, R-MFG-04, R-LEAK-05 (lid retained), R-ATT-04.

**Evidence:**
- `review/W3-report.md` W3b (FEA): engagement at detent rest is
  **0.18 / 0.68 / 1.18 mm** on the 89/90/91 mm rims. Worst ±0.2 mm print stack:
  −0.18 / 0.32 / 0.82 mm.
- With line contact the hook moves only 0.83 × the lift.
- Hook-rise margin to the bead is 0.12–0.16 mm.
- `band` (1:1 hook motion) pushes the root strain to 1.96 %, a fail.
- Compare `decisions.md` D-09 and `evidence/cad/cad_report.json`
  `hook_engagement_locked_*` = 0.6 / 1.1 / 1.6 (rigid CAD).

**What is wrong:**
- On the low end of the assumed rim range the hook overlaps only the steep outer
  flank of the elliptical bead. There it will cam outward under pull-off.
- The bead itself (paper, wet, hot) is not modelled at all.
- The zero-insertion clearance (0.1 mm) and the hook-rise margin (0.12 mm) are
  smaller than the ±0.2 mm print envelope. The 0.18–0.68 mm engagement is
  comparable to the stacked envelope.
- The rim range 89–91 mm is itself an assumption.

**Cheapest settling test:**
1. T1: measure bead OD (min and max, including the seam) and the bead underside
   height on ≥ 3 real cups. This settles which row of the table applies.
2. Then T2 axial pull-off of a PLA lid, locked, on those cups, against a stock lid.

### F3 — MAJOR — The load-bearing hook face is an unsupported 1.8 mm horizontal overhang in the only print orientation

**Requirements:** R-MFG-05, R-MFG-03, R-ATT-03, R-MFG-04.

**Evidence:**
- `exports/ASSEMBLY.md`: body printed upside down, deck on the bed, no supports.
- `params.py`: the hook spans z −5.1…−3.5 and r 45.6…47.4, so it projects 1.8 mm
  inward from the finger. Its top face (z −3.5, the face that bears on the bead)
  is the face that faces the bed, at ≈19.5 mm print height, over nothing.
- `slicing/slice_inspection.csv`: 36 overhang features, 0 support lines.
- The ring-retention bump (0.8 mm outward) has the same problem.

**What is wrong:**
- Unsupported horizontal overhangs sag toward the bed. In service that means
  upward, toward the bead underside.
- W3 gives the axial margin as 0.5 mm gap minus 0.34–0.38 mm hook rise, i.e.
  **0.12–0.16 mm**. Any sag above ~0.12 mm makes the hook collide with the bead
  while locking. The ring then either cannot reach the detent or crushes the bead.
- The hook face will also be rough and rounded, which weakens retention.
- "Prints with no supports" (D-02 selection reason 3) is true but hides this.

**Cheapest settling test:**
1. Print a 60° body sector coupon containing two fingers (about 10 min).
2. Measure the hook-top height relative to the deck with a depth gauge, compared
   with CAD (19.5 mm).
3. Alternatively, inspect the G-code layers at print height 19.4–19.8 mm for
   overhang perimeters.

### F4 — MAJOR — The shutter's split snap pin probably cannot assemble without cracking, and it gives the ridge seal no preload

**Requirements:** R-MFG-01, R-MFG-06, R-CLEAN-03, R-LEAK-05, R-LEAK-08, R-FLOW-04.

**Evidence:**
- `design/cl1_cad.py` `build_shutter`: pin Ø5.6, slot 1.4 mm, barb to Ø6.6,
  hole Ø6.0.
- The barb shoulder sits at deck underside − 0.15 mm.
- The pin is printed upright (shutter top face on the bed), so pin bending acts
  across the layers.

**What is wrong:**
- EB strain to close each half by 0.3 mm is 8–20 % (calculation above). Even
  allowing that EB over-predicts on such stubby beams, this is well above both
  the 1.2 % across-layer and 5.1 % in-plane screening limits W3 used.
- The pin will shear or lose its barb on the first assembly, or after a few wash
  cycles, since the assembly guide asks for removal each wash.
- With 0.15 mm axial play the ridge seal is loaded only by the shutter's weight
  (2.7 g) and the user's thumb. The analytic face-seal leak is 0.58 mL/s at a
  50 µm gap (tip-over, 60 °C), so the CARRY "closed" state is unsealed in practice.

**Cheapest settling test:**
1. Print the shutter (8 min) and a deck-hole coupon.
2. Do 10 insert/remove cycles and record cracking.
3. Measure the ridge-to-deck gap with feelers when closed.

### F5 — MAJOR — The drinking geometry is worse than a stock lid on onset angle and dribble path; the drinking tests are geometry-limited, not flow-limited

**Requirements:** R-FLOW-01, R-FLOW-05, R-DRIP-01, R-DRIP-02, R-DRIP-04.

**Evidence:**
- Tilt table above (analytical): first flow at **58.5° / 39° / 25°** for fills
  0.5 / 0.8 / 0.95.
- W2 drink-60 (2D, v2.0) first flow at ≈38.9°.
- `cad_report.json`: `slot_to_lid_edge` 11.9 mm; height above the rim 18.4 mm.

**What is wrong:**
- With the deck raised to z = 16 (D-09), drink-30 gives no flow at fill 0.5 or 0.8,
  and drink-45 gives no flow at fill 0.5.
- Flow leaves the slot onto a flat deck with no raised lip rim or catch. It must
  cross ~12 mm of flat deck to the sharp edge at r 51.3, then runs down the ribbed
  ring, unless the lips seal over the whole 12 mm.
- No CFD or analysis includes a mouth or the deck-top run-off. The W2 air box just
  counts "escaped" liquid.
- R-DRIP-02 still promises drainage via a "3° slope" that v2.0 does not have.

**Cheapest settling test:**
1. Make a cool-water PLA print.
2. Use a tilt jig with a protractor to record the onset angle at three fills.
3. Wipe-collect and weigh any liquid outside the slot after a 5 s pour.

### F6 — MAJOR — The tip-over and tilt "no leak" results come from perfect-seal idealisation; real leakage is a two-path problem

**Requirements:** R-LEAK-04, R-LEAK-05, R-LEAK-08, R-ATT-04.

**Evidence:**
- `review/W2-report.md` §3 and `evidence/cfd/summary.csv` tip-over: 2D, the rim
  seal and shutter are modelled as walls, the vent area is exaggerated 25×, the
  hold is 1 s (not 10 s), and air is incompressible.
- `evidence/analytic/analytic_results.csv` R-LEAK-05: vent leak 0.49–0.71 mL/s
  analytic; shutter gap 0.58–0.85 mL/s at 50 µm.

**What is wrong:**
- A single 1.2 mm vent cannot drain by itself (Bond number 0.05). Leakage happens
  when a second path admits air: the shutter gap or a non-contacting skirt (F7).
- Vent-side down, the shutter is uppermost and can admit air. Spout-side down,
  the shutter carries the full head while the vent admits air. Both orientations
  therefore leak if the shutter is not tight, and F4 says it will not be.
- In tilt-hold 45° vent-side down at fill 0.95, the vent exit is already below the
  free surface from 33.5° (table above).
- Neither the CFD near-zero nor the analytic rate is evidence. The 2D tip-over
  "≈0" must not be quoted as tightness (W2 says so too).

**Cheapest settling test:**
1. T8/T7 weigh tests on a PLA print with cool water: 4 orientations, 10 s.
2. Repeat with the vent taped, then the shutter taped, to separate the two paths.

### F7 — MAJOR — The rim seal depends on the sample, and the zero-insertion headline is contradicted by the seal skirt

**Requirements:** R-LEAK-01, R-LEAK-02, R-LEAK-06, R-ATT-01, R-ATT-07, R-PRES-03.

**Evidence:**
- `params.py` `SEAL_LIP_INTERF = 0.25` mm against the ±0.5 mm radial envelope
  (A-CUP-02).
- `decisions.md` D-08: 11–45 N dry push-on.
- `analytic_results.csv` CTX-GEOM: fill 0.95 liquid sits at z −3.8, above the
  z −6.5 seal plane.

**What is wrong:**
- On cups whose inner radius is > 0.25 mm above the assumed value, the skirt does
  not touch at all. D-08 says contact is lost on "smaller cups", but loss of
  contact needs a *larger* inner diameter, so that sentence should be checked. At fill 0.95 liquid is above the seal plane even upright.
  Slosh (±~6 mm surface rise at 1.5 m/s², analytical tan θ ≈ 0.15 across 84 mm)
  can then fill the skirt-to-wall crevice, pass over the crown between the stop
  ribs and run out under the fingers.
- The 2D CFD idealised this path as closed.
- A squeezed cup ovalises at the seal plane, which the stiff 1.2 mm cone cannot
  follow.
- The skirt friction, not the fingers, sets the fitting force (11–45 N).
  "Zero insertion force" should not be claimed for the lid.

**Cheapest settling test:**
1. Measure the cup inner diameter 6.5 mm below the crown on ≥ 3 cups
   (bore gauge or pi tape).
2. Do a dyed-water fill-0.95 shake test (T6) with towel capture per path.

### F8 — MAJOR — Locking is ergonomically and mechanically under-specified: reaction path, hot hand contact, no indicator, and an easy accidental unlock

**Requirements:** R-ATT-02, R-ATT-04, R-ATT-09, R-HEAT-01, R-FLOW-08.

**Evidence:**
- `review/W3-report.md`: ring torque 0.48–0.61 N·m (4° ramp, μ assumed), holding
  torque on the lobe flat 0.12–0.24 N·m, and force falling to 0.36–0.47 N/finger
  at 75–90 °C.
- `requirements.csv` R-ATT-09: "no lock indicator in v2.0".
- `analytic_results.csv`: deck 77.5–87.1 °C at 90 °C liquid.

**What is wrong:**
- The torque has to react somewhere. Skirt friction torque on the cup is
  μ·N·r ≈ 0.2–0.4 × 42–112 N × 0.041 m ≈ **0.35–1.85 N·m** (my estimate from the
  0.15–0.3 mm interference rows of the radial-load table). That is comparable to
  the lock torque, so twisting the ring while holding the cup may just spin the
  whole lid.
- The only body surface left to hold is the flat deck top. That is the hot face
  immediately after filling, and pressing a palm on it at ~85 °C is a burn risk.
- The ring is also the natural place to grip when picking up a lidded cup, and its
  hot holding torque is a fraction of a N·m behind a 0.15 mm detent.
- A forgotten or partial lock looks identical to a locked lid.

**Cheapest settling test:**
1. PLA set on a real cup.
2. Measure the twist torque with a spring scale on the ring rib, (a) holding the
   cup only and (b) holding the deck.
3. Do 20 pick-ups by the ring and count unintended rotation.

### F9 — MAJOR (evidence) — CFD coverage and convergence do not support any v2.0 fluid claim

**Requirements:** R-LEAK-02, R-LEAK-03, R-LEAK-04, R-FLOW-01, R-FLOW-02, R-FLOW-03, R-DRIP-01, R-PRES-02.

**Evidence:** `review/W2-report.md` revision table, `evidence/cfd/summary.csv`,
`evidence/cfd/mesh_convergence_drink45.csv`.

**What is wrong:**
- Only tip-over and drink-60 were run on v2.0, at one mesh level each. There is no
  v2.0 mesh study.
- The only mesh pair (drink-45) is v1 against v1.3, so it is geometry-confounded,
  and it has two levels, not three. Spout air-in changed 18 % and p_min 51 %.
- Slosh used the 8 mm deck (v1.2) for 3 s of the 10 s case.
- Holds were cut from 5 s to 1.5 s.
- Not run: carry-slosh-y, tilt-hold, after-sip, thermal-hold, drink-30, and the
  22/75/90 °C cases.
- The model is 2D per mm with a ×25 vent-area distortion.
- W2 itself analytically expects 3D vent throttling of ~0.1–0.6 kPa, comparable to
  the 0.1–0.2 kPa driving head. Glugging is therefore open, not "no glugging".

**Cheapest settling test:**
- Physical: video a timed pour onto a scale at ≥ 60 fps (T9). This is cheaper and
  more decisive than more 2D CFD.
- If CFD is still wanted: re-run on a frozen v2.0 snapshot at ≥ 3 mesh levels.

### F10 — MINOR — The 0.4 mm shutter gap is a capillary trap

**Requirements:** R-CLEAN-01, R-CLEAN-04, R-DRIP-02, R-DRIP-04.

**Evidence:** `params.py` `SEAL_RIDGE_H = 0.4`; contact angle 70° assumed
(A-FL-02).

**What is wrong:**
- Analytical capillary rise in a 0.4 mm slot is ≈ 11.7 mm at θ = 70°. Liquid that
  touches the shutter edge (it sits just beside the slot in the DRINK position,
  20°–80°) will be drawn under the 60° sector plate.
- This leaves a milk/coffee film that is invisible until the shutter is removed,
  which F4 suggests is fragile. It is also a source of post-sip drips.

**Cheapest settling test:** dyed water at the shutter edge on a flat print;
photograph the wetted area under a clear PETG shutter after 10 s.

### F11 — MINOR (evidence integrity) — Many run files are stale relative to v2.0

**Requirements:** all; mainly R-ATT-02, R-FLOW-04, R-DRIP-02, R-FLOW-06.

**Evidence and what is wrong:** see the "Claims that overstate the evidence" list
below for every item.

**Cheapest fix:**
- Regenerate the comments from computed values.
- Relabel the analytic rows `CL-1-v2.0`.
- Do a global search for slider/slope/mouth-rim/9°/13.4.

### F12 — MINOR — Material and model details that bias the FEA or the fit

**Requirements:** R-MFG-03, R-MFG-04, R-ATT-02, R-MFG-07.

**What is wrong:**
- **PP modulus.** W3 PP rows use the bulk modulus E = 1300 MPa, while
  `research.md` §3 lists printed Ultimaker PP at 253 MPa (XY). The PP forces and
  torques are not representative. PP is also rejected in §3.1(b), so those rows
  should be marked out of scope.
- **Cam first layer.** The ring's cam band is printed on the bed, so the lobe edge
  that W3 identifies as *the* contact line (z −5.6) is the first layer. Elephant
  foot there changes the lift (and strain and torque) by roughly the bed-squish
  amount, which is unmeasured.
- **Size and mass.** The set is 46.2 g against an unknown stock lid mass, with a
  103.8 mm OD over a 90 mm cup. Effects on stacking, cup carriers and cup holders
  are unassessed.

**Cheapest settling test:** measure the ring lobe radius at the first layer with a
caliper on a print; take printed PP modulus from the TDS or omit PP.

## Single best argument against CL-1

CL-1's whole advantage rests on a lock made of cantilevers that are
displacement-loaded across their layer lines. The lock's functional margins are:

- 0.1 mm zero-insertion clearance;
- 0.12 mm hook-to-bead rise margin;
- 0.18–0.68 mm FEA engagement.

Each is smaller than, or comparable to, the stacked ±0.2 mm print envelope.
W3's worst stack drops the nominal-rim engagement to 0.32 mm. They act on an unmeasured paper
bead, and the lock must keep them while running above the HDT of every
A1-mini-ideal material.

One hot fill can plausibly set the fingers, so both the "no crushing fit" and the
"positive retention" claims fail together. Meanwhile the fit force is set by a
skirt that loses contact over the upper ~quarter of the assumed ±0.5 mm radial
range (inner radius more than 0.25 mm above nominal). Net: the lid may
be no better retained, and no easier to fit, than a friction lid after first use.
It is also two-handed, 46 g and 18 mm tall.

## Next physical test most likely to disprove it

Run **T1, then T2, then T13 on real cups** in PETG:

1. Measure the bead OD and underside on ≥ 3 cups.
2. Lock the lid and measure axial pull-off dry.
3. Hold at 90 °C water for 30 min (operator-only).
4. Unlock and measure the **finger rest radius** (permanent set).
5. Re-measure fit force and pull-off.

If the rest radius drops by more than ~0.1 mm, or the 22 °C pull-off on the
smallest real cup is no better than a stock lid, CL-1's core claim is disproved.
The cheapest precursor is the F1 single-finger hot-set coupon, about 30 min.

## Claims in run files that overstate (or misstate) the evidence

1. **Hook engagement, rigid vs FEA.** `decisions.md` D-09 ("engagement
   0.6/1.1/1.6 mm") and `evidence/cad/cad_report.json` `hook_engagement_locked_*`
   use the rigid CAD value. W3's FEA gives 0.18 / 0.68 / 1.18 mm, and 0.32 mm on
   the nominal rim with the worst print stack.
2. **"Zero insertion force" / "no squeeze-on force".**
   - `decisions.md` architecture row D and selection reason (1) claim it, and the
     `HOOK_INNER_R_REST` comment in `params.py` claims "zero-insertion-force".
   - The lid as a whole needs 11–45 N dry (D-08 itself).
   - The zero-insertion clearance is 0.1 mm and is likely lost after hot use (F1).
3. **"Prints with no supports from one flat face"** (D-02 selection reason 3).
   True, but the retention face is an unsupported 1.8 mm overhang (F3).
4. **`research.md` §4 conflict table.** It resolves slosh with a "raised rim +
   recessed deck" and uses a slider. v2.0 has neither: the deck is flat, and the
   shutter is rotary.
5. **`requirements.csv`, stale v0 wording:**
   - R-DRIP-02 "drains toward spout (3 deg slope)": no slope exists.
   - R-ATT-02 "cam ring twist ~9 deg": it is 15°.
   - R-FLOW-04 and R-FLOW-08 talk about a "slider"; R-DRIP-04 a "mouth rim".
   - R-FLOW-06 "~98 mm²": it is 102.84.
6. **`exports/ASSEMBLY.md`:** "≈98 mm² arc slot"; the correct area is 102.84 mm².
7. **`evidence/analytic/analytic_results.csv`.** Every row is labelled
   `CL-1-v1` / `params-v1`, and the headspace note says "8 mm-high lid". The values
   were in fact computed on v2.0 (73.1 mL = π·40.2²·14.4). The labels misstate the
   geometry basis in the opposite direction.
8. **`assumptions.md`:**
   - A-CUP-02 "engagement 0.4–1.4 mm" (v1).
   - A-CUP-03 "HOOK_TOP_Z (-3.2)" (v2.0: −3.5).
   - A-CUP-04 "0.6 mm nominal" interference (v2.0: 0.25).
9. **`design/params.py`:**
   - The docstring says "REVISION v1".
   - The inline comments give 46.9 / 48.1 / 48.4 / 46.6 / 50.8 / 6.2 / 44.1 /
     13.4 / "18.5 mm lever". The computed values are 47.4 / 48.6 / 48.9 / 46.9 /
     51.3 / 14.2 / 43.9 / 21.0 / ~18.7–20.
   - The CAM_LIFT comment says "hook moves ~1:1"; FEA says 0.83:1.
10. **`physical-test-plan.md`:** the title "Twist-Lock *Slide* Lid", with slider
    tests in T2, T3, T6, T10 and T13. The test plan does not match the v2.0
    hardware, and T13 omits the finger rest radius after unlock.
11. **Statements that could be over-read** (W2 itself flags these correctly; the
    risk is downstream quotation):
    - "No glugging" (2D, vent area ×25).
    - Tip-over "≈0 escape" (perfect seals, 1 s hold).
    - "The drink-45 mesh study is within 5 %" (confounded, two levels, v1/v1.3,
      not v2.0).
12. **R-HEAT-03 `fail`.** It is judged against a *proposed* 0.2 mm threshold
    rather than a contract threshold. This is honest in direction, but it should
    say "fail against proposed threshold".

No claim in the run describes the cup fixture as measured. The ASSUMED labelling
of the fixture is consistent throughout the files I read.

## Uncertainties

- My EB strain estimates for the snap pin are crude: the beam is stubby
  (L/t ≈ 1–1.6), so shear dominates and true strain is lower. It is still very
  likely above 5 %.
- The tilt table is quasi-static, uses the assumed fixture and ignores menisci.
- The friction-torque estimate uses the run's analytic radial loads and assumed μ.
- I did not inspect the slicing PNGs. The overhang droop in F3 is inferred from
  geometry and the slicer's overhang count, not measured.

## Remaining work for the parent

- **Freeze params:** add a v2.0 snapshot.
- **Fix stale documents:** F11 and the claims list above.
- **Re-label results:**
  - mark the drinking and dribble results geometry-limited (F5);
  - do not quote the CFD tip-over figure as tightness (F6);
  - downgrade "zero insertion force" (F7) to "near-zero finger force; the skirt
    sets fit force".
- **Add tests:**
  - the F1 hot-set coupon and the F3 hook coupon to the physical plan;
  - finger rest radius after unlock to T13;
  - shutter pin cycling (F4).

## Files written

- `RR/review/R1-review.md` (this file).
- `RR/scratch/r1/r1_checks.py` (git-ignored scratch).

No other files were edited. No git operations. Peak memory was not measured
(trivial script).
