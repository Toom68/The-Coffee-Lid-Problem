# Assumptions and unknowns

## Shared benchmark status

- The cup market is assumed to be Australia, but no physical sample or packaging revision has been confirmed.
- All fields in the shared `reference-cup.json` are null. No dimensional measurement is treated as measured.
- Contract temperatures (22, 60, 75, 90 °C), fill fractions (0.5, 0.8, 0.95) and print dimensional error (-0.2, 0, +0.2 mm) are benchmark screening assumptions, not measurements.
- No absolute pass thresholds are frozen; this run reports raw values and comparisons only.

## Provisional design-envelope assumptions

These are adjustable parameters, not measured McCafé data. They exist only to make parametric CAD and screening possible while measurements are missing.

| Parameter | Provisional value | Basis | Status |
|---|---:|---|---|
| Rim outer diameter | 90.0 mm | common nominal lid/cup size, explicitly not verified | assumed |
| Rim inner opening diameter | 82.0 mm | conceptual clearance from nominal rim | assumed |
| Rolled-rim radial width | 4.0 mm | plausible paper-roll geometry | assumed |
| Rolled-rim axial height | 4.0 mm | plausible paper-roll geometry | assumed |
| Neck diameter 8 mm below rim | 86.0 mm | plausible taper | assumed |
| Cup top outer wall diameter below roll | 84.0 mm | plausible taper | assumed |
| Cup height | 110 mm | medium hot-cup estimate | assumed |
| Bottom inner diameter | 58 mm | tapered cup estimate | assumed |
| Usable volume to 15 mm below rim | 350 mL | medium cup estimate | assumed |
| Cup/lid friction coefficient | 0.25-0.45 | generic polymer/paper range for sensitivity only | assumed |
| Printed PETG elastic modulus at room temperature | 2.0 GPa | generic literature/order-of-magnitude value | assumed pending citation |

## Deliberately unresolved

- Hot wet paper compliance, rim ovality, seam step, coating, surface energy and friction.
- Actual stock-lid geometry and performance; no numerical superiority claim is currently justified.
- Steam generation, burn risk and food-contact suitability of any printed part.
