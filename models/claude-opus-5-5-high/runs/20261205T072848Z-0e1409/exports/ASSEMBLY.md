# CL-1 Twist-Lock Shutter Lid — assembly, BOM and Onshape guide

Units: **millimetres**. Frame: z = 0 at the (assumed) cup rim crown, +z up,
spout on +x, vent on −x. Geometry revision: see `evidence/cad/cad_report.json`
(`revision`). Source of truth: `design/params.py` + `design/cl1_cad.py`.

## Bill of materials (one lid set)

| # | Part | File (STEP / print STL) | Qty | Material (prototype) | Slicer mass PETG | Print orientation | Notes |
|---|---|---|---|---|---|---|---|
| 1 | Body (deck, seal skirt, 8 stop ribs, 12 cam fingers with hooks, vent stand-pipe, arc spout) | `cl1_body.step` / `cl1_body_print.stl` | 1 | PLA (cool fit) / PETG or PCTG (hot study) | ≈22.5 g | upside down: flat top face on the bed, no supports | all features hang from the deck |
| 2 | Cam ring (12 lobes, 36 grip ribs) | `cl1_cam_ring.step` / `cl1_cam_ring_print.stl` | 1 | same | ≈10.5 g | flat, cam band on the bed | slides up over the fingers from below |
| 3 | Shutter sector (split snap pin, sealing ridge, detent bump, thumb grooves) | `cl1_shutter.step` / `cl1_shutter_print.stl` | 1 | same | ≈2.7 g | top face on the bed, pin up | pin snaps through the Ø6 deck hole |
| — | Non-printed parts | — | **0** | — | — | — | optional silicone O-ring seal is a *conditional* future variant (research.md §3), not part of this geometry |
| — | Reference only: cup fixture | `cup_fixture_ASSUMED.step` | — | — | — | — | **assumed dimensions, not a McCafé measurement** |

Total ≈35.8 g PETG and ≈89 min on the A1 mini (Bambu Studio estimates for the
official profile, 15 % sparse infill; `slicing/slice_inspection.csv`). Cost at an
assumed AUD 35/kg ≈ AUD 1.25 of filament per set (assumption A-COST-01).

## Assembly (≈30 s, no tools)
1. Hold the body deck-down. Align the ring's wide **valleys** with the 12
   fingers and push the ring up over the finger feet until it clicks past the
   outward bumps (fingers flex ~0.5 mm inward). The ring is now captive between
   the bumps and the deck flange and turns freely in the UNLOCKED position.
2. Push the shutter's split pin through the centre hole from the top until the
   barb clicks under the deck. Rotate it until the detent bump drops into the
   dimple over the spout (CLOSED).

Disassembly for washing: squeeze the split pin from below and lift the shutter;
twist the ring to UNLOCKED and pull it down over the finger bumps.

## Operating states
| State | Ring | Shutter | Paths open |
|---|---|---|---|
| UNLOCKED (fit/remove) | 0° (valleys on fingers) | any | — lid drops onto the rim; seal-skirt friction only |
| CARRY | +15° (lobes on fingers, detent) | 0° closed | vent (Ø1.2 on a 6 mm stand-pipe) — always open |
| DRINK | +15° | +50° open | spout (≈98 mm² arc slot) + vent |
| AFTER-SIP | +15° | open or closed | deck drips drain back through the countersunk spout |

STEP assemblies: `cl1_assembly_carry.step`, `cl1_assembly_drink.step`,
`cl1_assembly_unlocked.step`, `cl1_assembly_exploded.step` (named components
`cup_fixture_ASSUMED`, `cl1_body`, `cl1_cam_ring`, `cl1_shutter`).
In the CARRY/DRINK STEP files the ring is shown rotated but the fingers are
**not deflected** (rigid CAD), so the ring lobes overlap the fingers by
CAM_LIFT = 1.5 mm — that overlap is the deflection demand analysed by W3, not
a modelling error.

## Onshape inspection guide
1. Import `cl1_assembly_carry.step` (units: millimetre). Keep "import as
   assembly".
2. Section view: plane **Top/Front through the origin**, normal = +Y. You see the
   spout (+x) and vent stand-pipe (−x), the seal skirt touching the cup wall at
   z = −6.5, the stop ribs on the bead crown (z = 0) and the 8 mm deck.
3. Section through a finger: rotate the section plane 15° about Z.
   Measure: hook inner radius 45.6 (rest), finger inner face 46.9, ring lobe
   radius 46.6, ring valley radius 48.4, hook top z = −3.2 vs bead underside
   z = −3.0.
4. Measure skirt tip radius (41.6) vs cup inner wall at z = −6.5 (41.35).
5. Import `cl1_assembly_drink.step` to check the shutter fully uncovers the
   arc slot (sector spans 20°–80°, slot −18°…+18°).
6. Replace `cup_fixture_ASSUMED` by a measured cup model before drawing any fit
   conclusion.
