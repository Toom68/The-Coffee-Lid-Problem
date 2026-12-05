# Physical test plan — draft

Physical testing is not authorised by this run and has not been performed. Printing, fitting, hot-liquid handling and food-contact use remain operator-controlled.

## Required reference acquisition

1. Obtain at least three McCafé medium hot paper cups and their stock lids from the same Australian market/region and packaging revision.
2. Record restaurant/region, collection date, packaging markings, sample IDs, instrument type/resolution and uncertainty.
3. Measure rim maximum outside diameter in multiple directions including the seam, inner opening, rolled-rim radial/axial profile, neck diameter at stated depths, height, taper, wall/bottom thickness, seam step and ovality.
4. Establish usable internal volume to a repeatable reference fill plane; do not use menu beverage volume as cup capacity.
5. Characterise the stock lid: material/markings, mass, rim interface, sip/vent geometry, attachment/removal forces and operating states.
6. Feed measured statistics back into `design/parameters.json`; do not edit the fixed cup or infer dimensions from generic cups.

## Print and inspection gate

1. Print the rim gauge first in the operator-approved calibration material. Measure printed gauge dimensions and use it only as a comparative gauge, not as proof of cup size.
2. Print the candidate only after exact functional materials/SKUs are selected. Record spool, colour, batch, drying, nozzle history, printer serial, firmware, Bambu Studio version, profiles, plate orientation, print failures and post-processing.
3. Inspect mouth-contact lands, valve seating planes, gasket holes, rim latch roots, vent tower bore and drain openings. Reject sharp edges, strings in critical passages, delamination, or incomplete gasket holes.
4. Measure mass, critical diameters, port dimensions, flatness and assembly actuation torque/force before liquid contact.

## Cool-liquid fit/leak screening

Use cool water first. Compare candidate and stock lid at matched fill fractions and states. Record mass before/after controlled upright carry, x/y slosh, 45° hold, 90° tip-over, drinking at 30/45/60°, and after-sip drainage. Separately capture leakage at sip, vent, rim and assembly joints using absorbent pads or food-safe dye. Record incomplete-closure and incorrect-assembly cases explicitly.

## Mechanism, cleaning and repeated-use screening

Cycle the rotary valve through open/close states dry, after cool-water exposure, and after a milk/sugar/syrup residue challenge chosen by the operator. Measure actuation force/torque, visible state accuracy, partial-closure leakage, disassembly/reassembly error, residue retention and drain time. Clean only by a declared procedure and repeat leak/function tests.

## Hot-use gate

Do not conduct hot-liquid testing until cool fit, retention, exact-material temperature review, print quality, food-contact review and operator acceptance criteria are complete. If hot tests are authorised, start at the lowest temperature, use secondary containment, measure liquid and lid-surface temperatures, and define maximum exposure time, leakage, deformation, actuation, and burn-risk stop criteria before filling. Never treat the printed prototype as food-contact safe by default.
