# Assembly and Onshape inspection guide — candidate v01

## Units and orientation

All CAD geometry is millimetres. The coordinate system has z upward, z=0 at the assumed cup rolled-rim top plane, and x positive toward the drinking/front side. The candidate STL/STEP parts are exported in assembled orientation, not print-oriented orientation.

## Exported components

- `lid_body.step/.stl` — rigid shell and valve deck
- `rotary_dial.step/.stl` — rigid rotary valve/drinking trough
- `valve_gasket_tpu.step/.stl` — planar valve gasket with raised lips
- `rim_seal_insert_tpu.step/.stl` — compliant rim insert
- `rim_fit_gauge.step/.stl` — nominal measurement aid, not part of the lid
- `reference_cup_placeholder_not_measured.step` — visual context only; not a measured McCafé cup and no STL is supplied as a printable artifact
- `assembly_open.step` — valve aligned for drinking
- `assembly_closed.step` — dial rotated 45° into the nominal closed state
- `assembly_exploded.step` — vertical separation for inspection

## Suggested Onshape checks

1. Import `assembly_open.step` and `assembly_closed.step` as millimetres.
2. Section along the x-z plane at y=0. Inspect the liquid slot at x≈+25 mm and vent hole at x≈−25 mm.
3. Compare open and closed rotations. The closed dial should cover both gasket ports; the open dial should align them.
4. Measure the nominal compression: gasket lip top is above the dial underside by the intended interference (0.25 mm nominal in the ideal CAD). Printed roughness and tolerances are not represented.
5. Inspect the rim groove in a section. The dimensions are assumptions, not measured McCafé data.
6. Use the exploded assembly to check disassembly order: dial → valve gasket → rim insert → body.

## Assembly intent

1. Place `rim_seal_insert_tpu` into the underside groove of `lid_body`.
2. Place `valve_gasket_tpu` on the body deck with the liquid slot toward positive x.
3. Align the rotary dial in the open orientation shown.
4. Press the slotted pilot hub into the central body socket until the lower barb engages. Do not use adhesive.
5. Rotate the dial 45° counter-clockwise for carry/closed and back to the shown orientation for drinking/open.

Assembly forces, snap retention, wear, friction and real sealing performance are unknown. These steps are a design intent, not a validated work instruction.
