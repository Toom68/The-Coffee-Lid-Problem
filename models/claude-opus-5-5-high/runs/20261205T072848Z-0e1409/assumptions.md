# Assumptions (run-local; none of these are measurements)

| ID | Assumption | Value used | Why / basis | Effect if wrong | How to replace |
|---|---|---|---|---|---|
| A-CUP-01 | Market / revision | McCafé medium hot paper cup, Australia, unknown revision | contract `market_status` = assumption | the entire fit is unverified | physical sample per `benchmark/MEASUREMENTS.md` |
| A-CUP-02 | Rim bead OD | 90.0 mm nominal, envelope 89.0–91.0 | generic 90-series hot cup family; **not McCafé data** | v2.0 hook engagement 0.18 / 0.68 / 1.18 mm on 89 / 90 / 91 mm (W3b FEA); outside it the lid either will not drop on (> 91.1) or engages < 0.4 mm | measure min/max OD over ≥3 cups incl. seam |
| A-CUP-03 | Bead section | 3.0 mm high × 2.8 mm radial, elliptical | generic rolled rim | HOOK_TOP_Z (−3.5 in v2.0) and stop-rib seat depend on it; axial play if the bead is shorter | scaled section of a cut cup |
| A-CUP-04 | Inner opening / taper | top ID 84.4, floor ID 56, height 108 mm, linear taper | chosen to give ~424 mL to rim crown | seal-skirt interference (0.25 mm nominal in v1.3+/v2.0) is directly set by the inner wall radius at z = -6.5 | inner diameter at 6.5 mm below crown, ±0.05 mm |
| A-CUP-05 | Paper wall | 0.45 mm, rigid in CAD | generic | real wet paper is compliant: relaxes hoop interference and can let hooks slip | wet/hot compliance test (MEASUREMENTS §"Behaviour") |
| A-CUP-06 | Fill plane | rim crown z = 0 | no agreed reference plane | fill 0.95 puts the liquid at z = -3.8 (above the skirt seal) | operator-defined fill plane |
| A-OP-01 | Temperatures | 22/60/75/90 °C | contract screening values, **not** McCafé serving data | — | — |
| A-FL-01 | Liquid | water property tables (ρ, μ, σ, p_sat) | coffee surrogate | milk drinks: lower σ, higher μ, foam | — |
| A-FL-02 | Contact angle | PETG ~70° (wetting, W2 nominal); PP ~100° | typical literature order | capillary hold-off at vent/gaps only if > 90° | sessile-drop test on printed coupons |
| A-FL-03 | Orifice Cd | 0.6 | sharp-edged orifice textbook value | ±30 % on vent/spout flow | — |
| A-TH-01 | Heat transfer | h_in 1000 W/m²K (condensing), h_out 5–25 W/m²K, k 0.2 W/mK | order-of-magnitude | deck temperature within ~1–10 K of liquid either way | thermocouple on printed lid (operator hot test) |
| A-MAT-01 | Prototype material | PLA for cool fit, PETG(HF)/PCTG for hot study | W1 research.md §3 | PETG/PLA HDT (≤ 69 °C at 0.45 MPa) is below a 90 °C liquid; **no hot-use claim** | hot creep test T12–T14 |
| A-MAT-02 | Density | PETG 1.27, PP 0.90 g/cm³ | typical datasheets | mass estimates only | slicer mass |
| A-PR-01 | Print error envelope | ±0.2 mm | contract screening value, not measured A1 mini accuracy | ZIF clearance is only 0.1 mm at the largest assumed rim: a +0.2 mm hook error would cause rubbing on a 91 mm rim | print calibration coupons |
| A-USE-01 | User lock action | ring twisted 15° to lock before carrying | design intent | a forgotten lock leaves retention to the seal skirt friction only (R-ATT-09) | usability trial |
| A-COST-01 | Filament price | AUD 35 / kg (assumed, not quoted) | order of magnitude for retail PETG | cost line only | supplier quote |
