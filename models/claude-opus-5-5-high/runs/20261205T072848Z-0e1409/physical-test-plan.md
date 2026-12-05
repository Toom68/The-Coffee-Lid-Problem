# Physical test plan — CL-1 "Twist-Lock Shutter Lid" (v2.0) vs stock McCafé lid

Status: **plan only — no physical test has been performed.** Printing and all
hot-liquid tests are **operator-controlled actions** outside the agent's
authorisation (benchmark/MEASUREMENTS.md). Thresholds below are **proposed**
(contract `absolute_pass_thresholds: null`); until the operator freezes them,
record raw values and differences versus the stock lid. Requirement IDs refer
to `requirements.csv`. Background: `research.md`.

> **v2.0 addendum (parent, after review R1).** This plan was drafted by W1
> against the v0 brief. Read "slider" as the v2.0 **rotary shutter** (50°
> rotation, detents), "~9° twist" as **15°**, and "mouth rim" as the deck's
> drinking edge. Add these cheap coupon tests **before** printing full lids:
>
> - **C1 hot set of a finger (R1 F1):** print a 2-finger sector coupon; clamp a
>   finger 1.7 mm inward; 30 min in 90 °C water (operator-only); release and
>   measure rest-radius loss (mm). Disproves ZIF re-fit if loss > 0.1 mm.
> - **C2 hook overhang droop (R1 F3):** measure hook top-face height and flatness
>   on the same coupon (depth gauge, ±0.02 mm); droop > 0.12 mm collides with
>   the bead.
> - **C3 shutter pin (R1 F4):** 10 insert/remove cycles of the split pin;
>   inspect for cracks; feeler-gauge the shutter–deck gap at the ridge.
> - **T13 addition:** after the hot hold, unlock and measure the finger rest
>   radius before re-measuring fit force and pull-off.
> - **T7/T8 addition:** repeat tip-over/tilt weighings with the vent taped, then
>   with the shutter taped, to separate the two leak paths (R1 F6).
> - **Lock torque vs lid spin (R1 F8):** torque to lock with the cup held, and
>   whether the whole lid spins on the cup before the ring turns.

## 0. Principles

- Same cup samples, same water, same operator and same procedure for stock lid
  and CL-1. Run the stock lid first in each session as the baseline.
- **Cool water (room temperature, record °C) first** for every test. Hot tests
  (§5) only after the cool equivalents are complete and any failure is fixed.
- Water only (optionally dyed with food colouring) for leak/flow tests. Milk
  foam only in the cleaning test (T15), cool.
- **No mouth contact** with printed parts and no drinking from CL-1 at any
  temperature: food-contact suitability of the printed article is not
  established (R-CLEAN-05). "Drinking" is simulated by a tilt/pour rig.
- Record for every reading: date/time, sample IDs, instrument and resolution,
  water temperature, ambient temperature, n, and raw values. Keep photos with a
  ruler in plane. Never back-fill or average away outliers; note them.
- Outcome per test: pass / fail (only against a frozen threshold),
  inconclusive (difference within instrument resolution, n < 3, or protocol
  deviation), not_run.

## 1. Equipment

| Item | Purpose | Notes |
|---|---|---|
| Digital caliper (record resolution, typically 0.01 mm) | rim OD/ID, bead, wall, printed part dims, deformation | low jaw force on paper |
| Pi tape / thin paper strip + ruler (optional) | rim circumference → mean OD | reduces ovality bias |
| Pin gauges or drill-bit shanks (1.0, 1.2 mm) | vent hole size / clogging | |
| Scale A, 0.01 g resolution (capacity ≥ 200 g) | absorbent-pad leak capture, drip mass, retained liquid | |
| Scale B, ≤ 0.1 g resolution, capacity ≥ 1 kg, ideally with PC/phone logging | whole-cup mass loss, pour-flow traces | otherwise film the display at ≥ 30 fps |
| Spring scale / digital luggage or force gauge (record range + resolution) | insertion, pull-off, slider force, squeeze force | |
| String + measured lever radius | lock/unlock torque = F × r | measure r with caliper |
| Tilt jig: wedges or hinged board at 30/45/60/90°, checked with phone inclinometer | tilt-hold, drink, tip-over | clamp cup by its lower body, not the rim |
| Slosh board on rails with end stops at ±9.5 mm, metronome at 4 beats/s | carry-slosh approximation | 9.5 mm = a/(2πf)² for a = 1.5 m/s², f = 2 Hz (analytical) |
| Phone camera ≥ 60 fps + tripod | glugging, jets, drips, timing | |
| Pre-weighed absorbent pads/paper towels, cut into labelled strips | per-path leak capture | weigh dry immediately before use |
| Food colouring, white paper, nitrile gloves, tray | path visualisation | |
| K-type thermocouples (≥ 2 ch) + logger, Kapton/foil tape | liquid and lid-surface temperatures | operator-only hot tests |
| Kettle, heat-resistant gloves, safety glasses, sink/tray | hot tests | operator-only |
| Timer | holds | |
| Dishwasher (record programme/temperature) or 40 °C water + detergent + sponge/brush | wash cycles | |

## 2. Samples

- Cups: ≥ 3, preferably 5 McCafé medium hot paper cups from one restaurant /
  packaging revision; record state (AU lid material differs by state —
  research.md §1.1), date, markings. Label C1…Cn and mark the side seam.
- Stock lids: ≥ 3 from the same supply (L1…Ln).
- CL-1 sets: ≥ 3 per material. Fit prototypes in PLA (cool tests T1–T3 only);
  functional sets in PCTG and/or PETG HF (all tests). Record printer, slicer
  profile, layer height, orientation, nozzle/bed temperature, filament lot,
  print time, mass. Optional print-error variants −0.2/0/+0.2 mm (R-MFG-04).
- Repeats: n ≥ 3 per case per fill per lid type unless noted. Use a fresh or
  fully dried cup when the paper is visibly softened; record cup reuse count.

## 3. Reference measurements (do first)

**T1 Cup rim and capacity** (benchmark/MEASUREMENTS.md; R-ATT-06, R-ATT-07)
1. Max outside rim OD at 0°, 45°, 90°, 135° and across the seam; min/max per
   cup and across cups. Optional pi-tape circumference.
2. Inner opening diameter at the bead, bead axial height and radial width
   (sacrificial cut section of one cup, photographed with scale).
3. Inner diameter at the CL-1 seal plane (nominally 6.5 mm below bead crown —
   use the measured value to re-parameterise CUP_* in `design/params.py`).
4. Seam step height near the rim (caliper/feeler), wall thickness, cup height,
   top/bottom ID.
5. Usable capacity: fill with water to the brim on scale B, then define the
   reference fill plane (operator decision, e.g. bead underside); compute
   masses for fill fractions 0.5/0.8/0.95.
6. Stock lid: mass, material marking, sip/vent sizes, photos.
Output: values for `reference-cup.json` (operator commits), not CL-1 claims.

## 4. Cool-water tests (22 °C nominal; record actual)

**T2 Fit, lock, pull-off, removal** (R-ATT-01…05, R-ATT-08, R-ATT-09)
1. Insertion: lid UNLOCKED, push straight down via spring scale on a flat
   plate; record peak force [N] and any visible bead buckle. Stock lid: normal
   press-on force recorded the same way.
2. Lock torque: string wound on cam ring, pull tangentially; torque = F × r.
   Record lock and unlock torque and whether the detent is felt.
3. Pull-off: cup clamped by lower body; pull lid axially via a hook/strap
   centred on the deck until release [N]. Dry cup, then after T13-equivalent
   cool wetting (30 min water contact) for R-ATT-08.
4. Misuse: fit without locking; record whether unlocked state is obvious
   (look/feel) and run T7 once unlocked (expected failure, documents risk).
5. Removal at fill 0.95 (cool): unlock, lift; capture spill on pads [g].
Proposed acceptance: insertion ≤ stock; pull-off ≥ 2 × stock; no buckle;
removal spill ≤ stock.

**T3 Slider and usability** (R-FLOW-04, -07, -08)
Push slider open/closed via spring scale [N]; 10 one-handed open/close trials
per hand while holding the cup; check slider does not move under 1 N.
Proposed: 3–15 N, ≥ 9/10 per hand.

**T4 Wall porosity** (R-LEAK-07)
Lid fitted, cup inverted over white paper in a tray with dyed water, 30 min.
Inspect deck/walls for dye weep (photo). Proposed: no weep.

**T5 Carry-upright leak** (R-LEAK-01)
CARRY state, fills 0.5/0.8/0.95. Place pre-weighed pad strips at spout, vent,
rim/skirt and joints; hold upright 30 s (optionally carry steadily). Weigh pads
(scale A). Proposed: 0.00 g on every path.

**T6 Slosh** (R-LEAK-02, -03, R-ATT-04)
Cup clamped upright on the slosh board; oscillate between ±9.5 mm stops at
2 Hz for 10 s along x (spout–vent axis) then y. Capture per path. Repeat 20
cycles total to check accidental unlock. T6b: same with slider OPEN.
Note: hand-driven motion only approximates the contract waveform; record video
to estimate the achieved amplitude/frequency. Proposed: ≤ 50 % of stock mass.

**T7 Tilt-hold 45°** (R-LEAK-04, -06, -08)
CARRY state, tilt 45° for 10 s in four azimuths: spout down, vent down, seam
down, 90° to spout. Per-path pads; isolate the vent by a separate pad (or a
second run with vent taped, labelled as diagnostic). Proposed: seal and slider
0.00 g; total ≤ stock.

**T8 Tip-over 90°** (R-LEAK-05, R-ATT-04)
Lay the cup on its side in a tray for 10 s (spout-down and vent-down). Weigh
tray/pads; record lid retention. 5 trials per lid type at fill 0.8.
Proposed: retained 5/5; mass ≤ stock.

**T9 Drinking flow (timed pour)** (R-FLOW-01…03)
DRINK state. Hinged rig tilts the cup to 30/45/60° over ~2 s and holds 5 s
over a catch container on logging scale B. Derive flow g/s from the mass trace
(or filmed display). Film the spout at ≥ 60 fps for glugging/jets. Three fills.
Proposed: continuous flow by 60°; no interruption > 0.2 s; peak/mean ≤ 2.

**T10 After-sip** (R-DRIP-01, -02, -04)
After T9 hold, return upright within ~1 s, hold 5 s with slider open, then
repeat with slider closed. Count drips off the lid edge (video), capture with
a pad ring below the rim; wipe-weigh deck/mouth-rim puddle with a pre-weighed
pad. Proposed: 0 external drips; puddle ≤ stock.

**T11 Squeeze** (R-PRES-03)
Fill 0.8, CARRY then DRINK state. Squeeze the cup at mid-height between two
pads via spring scale at stepped forces (record N); capture vent/spout output.
Proposed: ≤ stock at equal force. Hot squeeze is **not** planned.

## 5. Operator-only hot tests (60, 75, 90 °C — screening assumptions)

Preconditions: cool tests complete; functional material (PCTG/PETG) only —
**never PLA**; PPE; sink/tray; nobody in the spill path; operator decides to
proceed. Measure water temperature with the thermocouple immediately before
fitting. Stop at any lid lift, steam jet, crack, visible softening or
unlocking, and record it as a result.

**T12 Hot fill and pressure** (R-PRES-01)
Fill to 0.8 at each temperature, fit and lock CL-1 (slider closed) within a
recorded time; observe vent for 2 min (video). Record any expelled liquid or
lid lift. Repeat with the stock lid.

**T13 Thermal hold 90 °C, 30 min** (R-HEAT-01…04, R-DRIP-03, R-ATT-08)
1. Before: caliper key CL-1 dimensions (finger tip gap, seal-lip OD, deck
   flatness at 3 points, stand-pipe length, slider gap).
2. Thermocouples: liquid centre, deck underside near vent (if reachable via the
   vent without blocking it — otherwise outside surface only), mouth rim top,
   cam ring grip. Log every ≤ 30 s for 30 min; ambient recorded.
3. During: observe condensate escaping at slider gap/vent.
4. After: let cool to ambient, re-measure dimensions; repeat T2 pull-off and
   T7 tilt (cool) on the same lid. Time to cool to 60 °C recorded (R-HEAT-02).
Proposed: deformation ≤ 0.2 mm; pull-off ≥ 70 % of cold; contact
temperatures ≤ stock lid at same time.
Then repeat abbreviated holds at 60 and 75 °C if 90 °C fails, to bracket the
usable temperature (report as a range, not a rating).

**T14 Warm/cool cycles** (R-HEAT-05)
Three cycles 22 → 90 → 22 °C on one lid; T2 torque/pull-off and T7 after.

Hot tip-over and hot drinking-by-mouth are **excluded**.

## 6. Cleaning, durability, wash cycles

**T15 Residue, clogging, assembly** (R-CLEAN-01…04, R-MFG-06)
Cool milk foam poured over deck/slider and tilted through the spout 5×; leave
10 min; disassemble; rinse 10 s; inspect rails, cam lobes, finger slots,
stand-pipe (photo). Vent pin-gauge check. Wash (brush, 40 °C water +
detergent, 5 min), shake 3×, weigh retained water. Reassemble without tools,
note any wrong-orientation possibility.

**T16 Durability and wash cycles** (R-MFG-01, -02, R-HEAT-03)
- Cam lock/unlock 100 cycles; slider 500 cycles; check cracks, detent, force
  drift every 25/100 cycles.
- Wash cycles: one set hand-washed (40 °C, detergent, sponge, 5 min — mirrors
  the method in Acta Alimentaria 2025, research.md §3), one set dishwasher top
  rack (record programme). After 10 and 50 cycles: dimensions, warpage, T2
  pull-off, T7 leak. Dishwasher is a hot exposure → operator-only.
Proposed: no crack; force drift ≤ 20 %; no new leak path.

## 7. Reporting

One CSV row per reading (test ID, requirement ID, lid type, sample IDs, fill,
temperature, angle, raw value, unit, instrument resolution, n, notes) appended
to the run's results file by the parent, plus photos/videos with IDs. State
clearly which results are measured (this plan), which are simulated, and that
any acceptance is against proposed, not frozen, thresholds.
