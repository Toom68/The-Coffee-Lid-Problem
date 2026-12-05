# Independent architecture and printability screening report

Parent run: `20261205T064144Z-d5d31d`
Worker task: independent architecture/printability screening, depth 1, no subdelegation
Owned output: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/review/workers/architecture-scan-report.md`
Report time: 2026-12-05 UTC

## 1. Outcome

**Outcome: completed** for the bounded conceptual architecture and printability screening task.

This report defines three materially different complete lid architectures, maps them to R01-R22, identifies printability and misuse risks, and recommends one primary and one backup concept for the next CAD/prototype-screening iteration. It is **not** a measured-fit, physical-performance, food-contact, burn-safety, or hot-use validation. All cup dimensions remain provisional because the shared reference cup file is unmeasured.

## 2. Identity evidence and limits

- I was dispatched as a same-model engineering worker for parent run `20261205T064144Z-d5d31d` and performed the work in the same local workspace. The worker brief states that the required parent model/provider/selector is `swe-2-1-max` on Devin CLI and that parent runtime/config evidence is **configuration_verified only** (`models/swe-2-1-max/runs/20261205T064144Z-d5d31d/review/workers/architecture-scan-brief.md:3-6`).
- The brief permits the native `subagent_general` inheritance route because official Devin documentation says that profile uses the same model as the parent (`architecture-scan-brief.md:4-5`). I checked the public documentation at <https://docs.devin.ai/cli/subagents> on 2026-12-05; it says `subagent_general` uses “the same model as the parent agent,” while also warning that the CLI does not label which model a running subagent is using.
- I did not switch models, invoke another AI service, subdelegate, connect to a printer, print, purchase anything, create a PR, or commit.
- **Limit:** I have no backend attestation or independent runtime receipt exposing a resolved model identity for this worker. The honest identity level remains **configuration/inheritance evidence only**, not backend-attested identity.

## 3. Inputs actually used and exact evidence paths

Repository HEAD checked: `4ace30d77601dcfbb85e36bb32c23efe9b1cfbe6`, matching the brief's snapshot. SHA-256 values matched the brief exactly:

| Input | SHA-256 confirmed | Evidence path |
|---|---:|---|
| Contract | `0f674079d311f9a6a0aeef5788bce85cf53aeb3d1d94e1256613f003d68c79f8` | `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/contract.json` |
| Reference cup | `a692fb376bbfda6dd6302fc3daceda002bad20315f05be8913ed6140a2d99918` | `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/reference-cup.json` |
| Toolchain | `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c` | `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/engineering/toolchain.json` |

Key evidence used:

- Requirements R01-R22: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/requirements.csv:2-23`.
- No measured cup values; all measurement fields null: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/reference-cup.json:8-21`.
- Explicit rule not to infer dimensions from generic cups/photos and to preserve nulls: `reference-cup.json:33-39`.
- Provisional design-envelope dimensions and material assumptions: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/assumptions.md:14-26`.
- Unresolved wet/hot paper compliance, stock-lid performance, steam, burn risk and food contact: `assumptions.md:28-32`.
- Draft screening temperatures, fill fractions and dimensional-error envelope: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/contract.json:71-80`.
- Core carry/slosh/tilt/tip-over/drink/after-sip/thermal cases: `contract.json:81-90`.
- No absolute pass thresholds: `contract.json:100-101`; provisional work must remain unranked when reference inputs are missing: `contract.json:116`.
- Printer and process envelope: Bambu Lab A1 mini, 0.4 mm nozzle, 1.75 mm filament, 180 x 180 x 180 mm volume, 0.2 mm reference layer height, Generic PLA calibration only: `engineering/toolchain.json:21-34` and `README.md:26-29`.
- Toolchain success is installation calibration only, not lid validation: `engineering/toolchain.json:35-55` and `README.md:45-51`.
- Physical fit/leak checks should start with cool liquid and are operator-controlled; hot liquid needs predefined setup and acceptance criteria: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/MEASUREMENTS.md:54-57`.
- Parametric concepts must disclose assumptions and leave verified McCafé fit unresolved: `MEASUREMENTS.md:71-73` and `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/PROTOCOL.md:54-59`.

I did **not** read competitor designs, competitor conversations, other model folders, or other worker outputs.

## 4. Common constraints and first-order sizing envelope

### 4.1 Geometry and manufacturing envelope

The following are provisional CAD starting points, not measurements:

| Parameter | Provisional screening value | Basis/status |
|---|---:|---|
| Rim outer diameter | 90.0 mm | explicitly assumed, unverified (`assumptions.md:16`) |
| Rim inner opening diameter | 82.0 mm | explicitly assumed, unverified (`assumptions.md:17`) |
| Rolled rim radial width / axial height | 4.0 mm / 4.0 mm | plausible paper-roll geometry only (`assumptions.md:18-19`) |
| Neck diameter 8 mm below rim | 86.0 mm | assumed (`assumptions.md:20`) |
| Cup top outer wall diameter below roll | 84.0 mm | assumed (`assumptions.md:21`) |
| Print dimensional error sensitivity | -0.2, 0, +0.2 mm | screening envelope, not measured printer capability (`contract.json:79-80`) |

Common printability rules for all three concepts:

1. **Bed fit is not a constraint** at the assumed scale: even a 95-105 mm diameter lid uses far less than the A1 mini's 180 x 180 mm bed. Height should still be kept roughly below 55 mm for a low-risk lid package, well inside the 180 mm vertical limit.
2. **Rigid wall thickness:** use 1.6-2.0 mm for the rim hoop/deck/valve bodies as a first CAD value. This is approximately 4-5 nominal 0.4 mm extrusion widths and avoids depending on a single perimeter. Local thin flexures may be thinner, but must be separately validated.
3. **Moving rigid-rigid clearance:** start with 0.4-0.6 mm diametral clearance for shafts, sliders and rotary carriers because the screening print-error envelope is +/-0.2 mm. Do not expect rigid printed-on-printed flatness alone to provide a liquid seal.
4. **Critical liquid passages:** start with a 7-10 mm equivalent hydraulic diameter for the drinking path. This keeps velocities low, reduces jetting sensitivity, permits brush inspection, and reduces clogging sensitivity.
5. **Critical air passages:** avoid critical widths below about 2.5-3.0 mm unless later testing justifies them. Small hydrophobic membranes, capillary vents and narrow duckbill slits are high clogging/cleanability risks under R16.
6. **Snap-fit rim interface:** use 6-8 independent compliant latches rather than one continuous brittle snap. Start with 8-12 mm circumferential latch width, 1.0-1.3 mm flexure thickness, and 0.6-1.0 mm radial engagement under the assumed rolled rim. Sweep these parameters over rim ovality/seam/print-error cases. Include a broad axial load-spreading land so retention does not depend on crushing the paper rim.
7. **Layer-orientation warning:** monolithic vertical snap fingers printed upright have bending stress across layer boundaries. A separate flat-printed spring/latch ring or replaceable latch clips should be evaluated if monolithic latches fail screening. This is a prototype-manufacturing concern, not a final design decision.
8. **Condensation management:** every concept needs a sloped underside, a drain-back path into the cup, and an openable/cleanable condensate trap in the vent labyrinth. Hidden absorbent or sealed cavities are unacceptable under R15.
9. **Material status:** Generic PLA is only the calibration profile; no functional hot-liquid material has been selected. PETG modulus in `assumptions.md` is only a generic order-of-magnitude assumption pending citation. No concept below is approved for hot coffee contact.

### 4.2 Order-of-magnitude port sizing check

A simple incompressible orifice estimate, using `Q = Cd A sqrt(2 DeltaP / rho)` with `Cd = 0.6`, was used only to avoid obviously undersized passages. It is not CFD and not physical evidence.

- At 10 mL/s, mean velocity is about 0.35 m/s through a 6 mm circular port, 0.20 m/s through 8 mm, and 0.13 m/s through 10 mm.
- With only 30 mm of water-equivalent head (about 294 Pa), ideal-orifice flow through an 8 mm port is order 23 mL/s; through 6 mm it is order 13 mL/s. Real entrance losses and geometry will reduce this, but an 8-10 mm drinking port is a plausible low-jetting starting range.
- A 3 x 3 mm air opening is pneumatically large at small pressure differences in the idealized estimate (tens of mL/s at tens of Pa). The real air-path problem is therefore expected to be **water/foam exclusion, cleaning and path losses**, not merely sonic/orifice capacity. This supports a protected, inspectable vent of roughly 3 x 3 mm minimum rather than a pinhole.

These numbers justify initial CAD proportions only. They do not establish R01/R02/R05/R06/R11 performance.

## 5. Architecture A — coaxial rotary planar valve with sequenced vent

### 5.1 Concept and construction

A low-profile circular lid uses a rigid rim/deck shell and a top-access rotary valve disc. Rotation of a thumb tab through about 35-45 degrees moves the disc between a hard-stop carry state and a hard-stop drinking state.

Principal parts:

1. **Base rim shell and deck:** parametric snap-on cup interface, six or eight compliant rim latches, broad rim seating land, sloped underside, drinking trough at the front, central raised valve platen.
2. **Rotary valve disc:** approximately 38-44 mm diameter, 3-4 mm thick, with a D-shaped or keyed central hub, an external thumb tab, angular hard stops, and visual carry/drink index marks.
3. **Valve seat/gasket layer:** preferably a removable compliant flat gasket or membrane laminate on the disc underside. A food-contact silicone sheet is the obvious candidate class, but it is **not yet an approved listed non-printed component** and requires separate food-contact/hot-use evidence. A rigid printed-only valve is expected to leak without this or another validated compliant seal.
4. **Openable vent labyrinth cover:** a flat cap covering a serpentine vent groove and condensate trap so the complete air path can be brushed and inspected.
5. **Retaining/preload feature:** central bayonet or retaining clip with three printed cantilever preload arms. The preload is adjustable in CAD; excessive preload is a creep and wear risk.

Simplified path logic:

```text
cup liquid --tilt--> front liquid port in deck --aligned hole in rotary disc--> open drinking trough -> mouth
cup headspace -------> central/rear vent port ----disc groove routing--------> labyrinth in carry / larger direct vent in drink
```

### 5.2 Operating states

1. **Carry, indexed closed:** the rotary land covers the liquid port with at least 3 mm circumferential seat overlap. The drinking path is positively blocked. The vent remains connected through a serpentine, uphill condensate-trapping labyrinth so steam/trapped air can equalise without a direct straight leak path.
2. **Transition:** the angular port timing is close-biased. The liquid port remains covered until the vent path has continuity. There is no angular position in which the liquid and air grooves cross-connect.
3. **Drink, indexed open:** the disc hole aligns with the liquid port and opens into the exposed drinking trough. The vent groove switches to a wider/direct outlet path to reduce glugging. Hard stop plus tactile detent indicates full travel.
4. **Disassembly/cleaning:** the disc is lifted only after moving to a separate keyed service position or pressing a visible center release. The service action is intentionally distinct from normal rotation.

### 5.3 Liquid, air, steam and condensation paths

- **Liquid release:** front cup-side liquid port, nominally oval 8 x 10 mm, passes vertically through the aligned rotary disc into an open trough. The trough is 14-18 mm wide, 4-6 mm deep, with a 2-3 mm lip radius and slopes back toward the port for after-sip drainage.
- **Air replacement:** headspace vent is away from the liquid port, preferably central/rear. In drink state it connects to a slot of about 3 x 5 mm minimum. In carry it connects through a 3 x 3 mm minimum-width labyrinth with two vertical baffles and a liquid trap.
- **Steam/pressure:** the carry vent is never fully sealed. Rotation must not create a fully closed steam state. The labyrinth outlet is remote from the mouth and oriented to reduce direct splash escape.
- **Condensation:** underside deck slopes back to a drain region. The vent trap has a drain-back opening that returns condensate to the cup when upright. The labyrinth cover removes for washing.

### 5.4 Sealing principle and misuse modes

- **Seal:** axial compression of a compliant flat gasket against a wide planar annular seat; rotary motion only changes port registration, not the normal sealing force.
- **Misuse/failure modes:** partial rotation; wrong disc angular orientation; missing/upside-down gasket; debris or milk residue on the flat seat; over-tightened preload clip; wear/rounding of hard stops; gasket compression set; user rotating while drinking; liquid entering vent during tip-over.
- **Fail-safe/mistake-evident features:** asymmetric key, visible arrow alignment, tactile detents, a close-biased angular sequence, contrasting carry/drink markings, and a design where an obviously incomplete rotation leaves the liquid port closed rather than half-open. Missing gasket prevention is unresolved unless a captive gasket carrier can be designed.

### 5.5 Cleaning, assembly and manufacture

- **Cleaning:** disc, gasket and labyrinth cover must be removable without tools. All grooves should be at least 3 mm wide and accessible to a brush. The flat seat is inspectable, but the seat/gasket crevice is still a contamination risk.
- **Assembly:** approximately 4-5 parts depending on whether the gasket is separate or captive. Assembly order is mistake-evident if the disc hub is D-shaped and the labyrinth cover has one-way geometry.
- **A1 mini orientation/support:** print the base upright as installed; print the disc and labyrinth cover flat. Arrange the stationary valve seat in the base as an upward-facing planar printed surface where possible; do not rely on a textured-bed surface as a precision seal face without post-processing. The compliant gasket, not the bare disc underside, is the intended sealing surface. Avoid supports inside liquid/vent passages. Use 45-degree chamfers under rim hooks and valve-platen overhangs.
- **Print concerns:** flatness/warping of the valve platen, ringing/dimensional error around circular ports, layer-induced roughness on sliding surfaces, creep of printed preload arms, and monolithic rim-latch layer orientation.

### 5.6 First-order CAD starting dimensions

| Feature | Initial range for parametric CAD | Notes |
|---|---:|---|
| Valve disc diameter | 38-44 mm | large enough for separated ports/grooves, small enough for a 90 mm assumed lid |
| Rotation angle carry-to-drink | 35-45 deg | must permit distinct tactile stops |
| Liquid port | 8 x 10 mm oval or 8-9 mm round | low velocity and brushable |
| Direct vent slot | 3 x 5 mm minimum | validate for foam/clogging |
| Carry labyrinth section | 3 x 3 mm minimum | inspectable, not a pinhole |
| Seat land width around liquid port | >=3 mm | leakage tolerance versus print error |
| Disc thickness | 3-4 mm | rigid enough for flatness, low mass |
| Axial gasket compression | 0.3-0.7 mm initial | only after material selection/testing |
| Rigid rotary radial clearance | 0.4-0.6 mm diametral | accounts for +/-0.2 mm screening error |
| Overall lid diameter | parameterised, about 95-102 mm at assumed rim | all cup dimensions unverified |

### 5.7 Biggest risk and evidence needed

**Biggest risk:** the planar rotary seal leaks or wears because printed flatness, surface roughness, debris, thermal creep and gasket compression set undermine the apparently simple mechanism.

Evidence needed: measured cup/rim profile; sliced geometry and mass/time; valve-seat flatness and leak sensitivity over +/-0.2 mm print error; actuation torque; incomplete-rotation leakage; residue/foam contamination tests; repeated rotation wear; hot-creep/seal-force loss; food-contact evidence for all exposed materials; CFD/analytical airflow and liquid-flow studies; cool-liquid physical leak tests before any hot test.

## 6. Architecture B — linear slide cam with peel-up flexible membrane gate

### 6.1 Concept and construction

A low-profile lid uses a rigid rim/deck shell, an open drinking trough, and a removable compliant membrane cassette. A linear thumb slider moves forward/backward 14-18 mm. In the carry state it presses a membrane pad normally onto the liquid port. In the drink state a cam peels the membrane upward rather than dragging it across the seat, opening a large liquid port and sequencing a direct air vent.

Principal parts:

1. **Base rim shell/deck:** common parametric rim attachment, front open drinking trough, rear/central vent manifold, underside drainage slope.
2. **Membrane cassette:** removable compliant membrane clamped in a rigid frame. The membrane may be food-contact silicone sheet or a validated flexible printed material; neither is currently approved. A duckbill-type slit variant is possible but is not the preferred first implementation because slits are harder to inspect and clean.
3. **Linear slider/cam:** rigid top slider with broad finger pad, close/open index marks and an over-center or detent feature.
4. **Vent shutter/labyrinth:** a protected carry labyrinth remains open for steam. The slider also opens a larger direct vent in drink state.
5. **Openable clamp/labyrinth cover:** serviceable without tools if feasible.

Simplified path logic:

```text
cup liquid -> large sump -> 8 x 10 mm liquid port -> lifted membrane gap -> open trough -> mouth
cup headspace -> vent port -> always-open protected labyrinth in carry
                            -> additional direct vent uncovered by slider in drink
```

### 6.2 Operating states

1. **Carry:** slider fully forward. Cam rib compresses the membrane pad normally onto the liquid port. The liquid seal is not dependent on sliding friction. The direct vent is closed; the protected labyrinth remains open for steam equalisation.
2. **Transition:** as the slider retracts, it first uncovers/assists the direct air vent, then peels the membrane off the liquid port. This sequencing reduces vacuum-lock and sudden jetting risk.
3. **Drink:** slider fully retracted against a hard stop/detent. Membrane is lifted 1.5-2.5 mm at the port edge, exposing a large low-speed opening into the open trough.
4. **Service:** slider moves to a separated service position or releases the membrane cassette. Cassette orientation is asymmetric.

### 6.3 Liquid, air, steam and condensation paths

- **Liquid release:** liquid passes through a large oval port, preferably 8 x 10 mm, into a shallow open trough. No long concealed drinking tube is required.
- **Air replacement:** direct vent slot about 3 x 5 mm opens in drinking state; carry labyrinth remains about 3 x 3 mm minimum and is physically separate from the liquid trough.
- **Steam/pressure:** labyrinth is always open even if the slider is fully closed. The direct vent is additionally opened in drinking. The vent outlet faces away from the mouth and is protected by baffles.
- **Condensation:** membrane seat and trough slope back toward the cup; labyrinth condensate trap drains inward when upright. The cassette is removable so condensate films are inspectable.

### 6.4 Sealing principle and misuse modes

- **Seal:** broad compliant pad compressed perpendicular to the liquid seat. This is more tolerant of small flatness errors than rigid-on-rigid sliding. Peel opening reduces abrasive wear compared with sliding the membrane across the port.
- **Misuse/failure modes:** slider left halfway; membrane cassette reversed; membrane missing or incorrectly clamped; residue trapped under pad; compression set/tearing; cam wear; direct vent opened while liquid remains sealed or vice versa; user pressing the flexible trough area; membrane contacting hot liquid and losing elasticity.
- **Fail-safe/mistake-evident features:** asymmetric cassette, witness marks, close-biased detent, tactile end-of-travel click, and cam timing that keeps liquid closed until vent continuity exists. A red/orange visible band in non-carry positions would make incomplete closure obvious in CAD/physical mockups.

### 6.5 Cleaning, assembly and manufacture

- **Cleaning:** better than a hidden duckbill if the membrane is a broad peel pad and all seats are exposed. The membrane frame crevice is still a residue trap. The cassette must be removable and dishwasher/cleaning-method suitability is unknown.
- **Assembly:** base shell, membrane/cassette, slider, labyrinth cover and possibly a retaining spring/latch. More assembly-sensitive than Architecture A because membrane orientation and clamp preload are critical.
- **A1 mini orientation/support:** print base upright; slider flat; rigid cassette frame flat. If the membrane itself is printed, print it flat and thin, but repeated bending may delaminate depending on material. Use no support inside liquid or vent passages. Cam slopes should be <=45 degrees where possible.
- **Print concerns:** thin membrane material qualification, cam surface roughness, slider binding from warping, rim latch layer orientation, and cumulative tolerance stack at the membrane clamp.

### 6.6 First-order CAD starting dimensions

| Feature | Initial range for parametric CAD | Notes |
|---|---:|---|
| Slider travel | 14-18 mm | enough for vent-before-liquid sequencing |
| Liquid port | 8 x 10 mm oval or 8-9 mm round | same low-speed/brushable target as A |
| Direct vent slot | 3 x 5 mm minimum | validate by CFD/physical testing |
| Carry labyrinth section | 3 x 3 mm minimum | cleanable protected steam path |
| Membrane pad overlap beyond port edge | 2.5-4.0 mm all around | accommodates print error/residue sensitivity |
| Membrane thickness | 0.5-1.0 mm initial | purely provisional until material/process validation |
| Membrane peel lift in drink | 1.5-2.5 mm at sealing edge | adequate opening without excessive stress |
| Membrane compression in carry | 0.3-0.7 mm initial | must be measured, not guessed for final design |
| Slider/rail clearance | 0.4-0.6 mm diametral/equivalent | avoid binding over +/-0.2 mm print error |
| Trough width/depth | 14-18 mm / 4-6 mm | open, drainable mouth interface |

### 6.7 Biggest risk and evidence needed

**Biggest risk:** membrane/cassette material and assembly integrity. Compression set, tearing, incorrect clamping or hot-temperature loss of resilience can convert a promising seal into a leak without obvious user feedback.

Evidence needed: membrane material selection and food-contact evidence; peel/compression force versus temperature; leakage over print-error and residue cases; cyclic peel testing; cassette retention/misassembly test; direct-vent airflow and foam clogging; cleaning/residue inspection; hot creep and burn-risk assessment; cool-liquid physical tests before any hot test.

## 7. Architecture C — fold-up smooth-walled deformable spout with pinch-seal cradle

### 7.1 Concept and construction

A non-flat drinking architecture uses a removable, smooth-walled deformable spout/boot stored low in a recessed front cavity during carry and raised into an ergonomic drinking position for use. The boot is not a deep internally corrugated bellows; it is a smooth-lumen flexible tube with shallow external reinforcement ribs and controlled fold zones. This preserves some deformability while reducing residue-trapping convolutions.

Principal parts:

1. **Base rim shell/deck:** common parametric cup interface with recessed spout storage cavity, rear thumb latch, underside drain slope and vent manifold.
2. **Flexible spout cartridge:** smooth inner lumen, lower rigid inlet collar, two controlled ovalization/fold zones, upper rigid or semi-rigid mouthpiece. Material is unresolved; food-contact/hot-use evidence is absent.
3. **Pinch/cradle cover:** when closed, two broad pinch bars flatten the boot at separated locations. The cover does not touch mouth-contact surfaces directly.
4. **Lift/latch mechanism:** rear thumb slider or lever releases the cover and a printed spring or manual tab raises the spout. A detent confirms fully deployed position.
5. **Vent system:** protected carry labyrinth plus a direct vent uncovered when the spout is fully deployed.

Simplified path logic:

```text
carry:  cup liquid -> inlet collar -> flattened/kinked boot at two pinch lines = closure
drink:  cup liquid -> inlet collar -> straightened smooth boot -> raised mouthpiece -> mouth
air:    cup headspace -> labyrinth in carry / additional direct vent in deployed drink state
```

### 7.2 Operating states

1. **Carry folded:** spout is low and visible in its cradle. Two broad pinch lines compress the boot. Cover/latch is fully engaged. Steam venting remains through the protected labyrinth.
2. **Release/transition:** thumb slider moves the cover. The direct vent starts opening before the pinch fully releases. The spout rises or is flipped up in one motion if the spring/latch ergonomics prove feasible.
3. **Drink deployed:** mouthpiece is raised 30-40 mm above the deck and angled roughly 20-35 degrees toward the user. The boot lumen is round/oval and unobstructed. Nose clearance and aroma access are better than flat trough concepts.
4. **After-sip reclose:** lowering the spout should squeeze residual liquid back toward the cup rather than out of the mouthpiece. If testing shows it spits liquid externally, this architecture fails R08 unless geometry is revised.
5. **Service:** cartridge removes from its inlet collar for inside-out rinsing/brush inspection.

### 7.3 Liquid, air, steam and condensation paths

- **Liquid release:** 7-9 mm hydraulic diameter smooth boot lumen. Avoid sharp restrictions at the inlet collar and mouthpiece. The raised mouth outlet is about 10 x 14 mm oval with generous lip radius.
- **Air replacement:** 3 x 5 mm direct vent in drink state, physically remote from the spout outlet; carry labyrinth 3 x 3 mm minimum.
- **Steam/pressure:** the labyrinth remains open in carry. Do not rely on the compressed boot as the only pressure boundary; thermal pressure must not force the latch open.
- **Condensation:** boot interior drains back through the inlet collar when upright/deployed. The storage cradle has drain holes back into the cup, not stagnant external wells. Fold zones are the highest condensate/residue retention risk.

### 7.4 Sealing principle and misuse modes

- **Seal:** mechanical flattening/kinking of a compliant smooth boot at two separated pinch lines, plus a latched cover. Unlike a simple kinked straw, the pinch bars and their compression distance are explicit CAD parameters.
- **Misuse/failure modes:** spout not fully raised; spout twisted during assembly; latch partially engaged; boot inverted; fold-zone cracking or permanent set; mouthpiece contaminated by cradle/cover; residual liquid trapped in folds; pinch compression insufficient after hot aging; unexpected re-expansion opening the drinking path in a bag.
- **Fail-safe/mistake-evident features:** if the latch is not engaged, the spout remains visibly popped up; a color/witness band is hidden only in fully closed state; asymmetric cartridge key prevents reversed assembly. A positive travel stop prevents over-pinching.

### 7.5 Cleaning, assembly and manufacture

- **Cleaning:** weakest of the three. The smooth lumen helps, but fold zones, the inlet collar interface and the storage cradle are difficult to inspect. The cartridge must be removable and withstand repeated washing without deformation. No cleaning superiority is claimed.
- **Assembly:** base shell, boot cartridge, mouthpiece if separate, cover/latch, spring feature and vent/labyrinth parts. Highest part count and most sensitive alignment of the three.
- **A1 mini orientation/support:** print the base upright. Print the boot separately in its deployed upright shape so the lumen is open and support-free; use external ribs rather than deep internal bellows. The mouthpiece may need to be a separate flat/vertical printed part to avoid supports inside the lip. Use self-supporting chamfers/angles for the chosen orientation and avoid horizontal overhangs inside fluid paths.
- **Print concerns:** flexible-material extrusion reliability on the A1 mini is unverified in the supplied evidence; thin-wall dimensional variability dominates pinch force; layer orientation and fatigue at fold zones are critical; hot creep may permanently change compression.

### 7.6 First-order CAD starting dimensions

| Feature | Initial range for parametric CAD | Notes |
|---|---:|---|
| Boot deployed length | 55-70 mm | enough for raised non-flat drinking while staying compact |
| Boot hydraulic diameter | 7-9 mm | low velocity and brushable |
| Boot wall thickness | 0.8-1.4 mm initial | highly material-dependent; no hot-use claim |
| Controlled fold radius | 6-10 mm | reduce cracking/permanent set |
| Pinch-bar contact width | 2.5-4 mm | broad enough to seal without cutting boot |
| Mouth outlet | 10 x 14 mm oval initial | ergonomic mockup required |
| Raised mouth height above deck | 30-40 mm | nose clearance/aroma trade-off |
| Mouthpiece angle | 20-35 deg | ergonomic mockup required |
| Direct vent slot | 3 x 5 mm minimum | same as other concepts |
| Storage cavity depth | 8-12 mm | must drain inward and avoid mouth contact |

### 7.7 Biggest risk and evidence needed

**Biggest risk:** flexible-boot material performance. Hot creep, repeated folding, permanent set, cracking, residue retention and unknown food-contact suitability all concentrate in the same component that provides both flow and sealing.

Evidence needed: validated flexible material/process route; cyclic fold/pinch testing at room and elevated temperature; leak state after aging; reclose droplet/spit testing; cleaning residue mass/inspection; lumen flow restriction in partially deployed states; assembly misalignment tests; ergonomic mockup; food-contact and burn-risk evidence.

## 8. Compact R01-R22 screening matrix

Legend: `+` = comparatively favorable conceptually; `±` = conditional/unproven or architecture-neutral; `-` = comparatively unfavorable/high burden. These are **screening judgments, not measured scores**. Requirement definitions are in `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/requirements.csv:2-23`; all require evidence because every status is currently `not_run`.

| Req. | A rotary planar valve | B slide/peel membrane | C deformable raised spout | Screening rationale |
|---|---|---|---|---|
| R01 carry-spill-sip | ± | + | ± | A has positive closure but flat-seat leak risk; B's normal-force compliant seal is most forgiving; C depends on pinch/kink repeatability. |
| R02 carry-spill-vent | ± | ± | ± | All use an open steam labyrinth, so vent leakage in tip-over is nonzero and must be measured; direct vent closure helps but does not eliminate labyrinth leakage. |
| R03 rim-seal-leak | ± | ± | ± | Common rim interface; actual rim ovality, seam, wet compliance and dimensions are null. |
| R04 retention | ± | ± | ± | Common snap/latch interface; paper crushing and retention force unmeasured. C's taller mechanism may see larger accidental loads. |
| R05 drink-flow | ±/+ | + | ±/+ | A and B can use large straight ports; C can flow well when fully deployed but partial deployment can throttle flow. |
| R06 air-replacement | + | + | ± | A/B explicitly sequence a direct vent before liquid opening; C depends more on latch/cover timing. |
| R07 state-transition | + | ±/+ | ± | A rotary tab is one-handed and indexed; B thumb slide is simple but partial-state ambiguity remains; C requires reliable deploy/reclose ergonomics. |
| R08 after-sip-drips | ± | ± | - | A/B open troughs can drain; C fold/cradle can trap or spit residual liquid. |
| R09 mouth-ergonomics | ± | ± | + | C's raised angled mouthpiece has best nose/lip clearance potential; A/B flatter troughs need careful mockups. |
| R10 aroma | ± | ± | + | C preserves nose exposure best; A/B can still use open troughs but are less favorable. |
| R11 steam-pressure | ±/+ | ±/+ | ± | A/B have explicit always-open carry labyrinth plus controlled direct-vent sequencing; C has labyrinth but flexible-volume/latch interactions are less predictable. |
| R12 heat-retention | ± | ± | ± | No thermal model or comparative baseline. Larger open troughs/cavities and vent area may increase heat loss; not yet quantified. |
| R13 hot-material | ± | - | - | A mostly rigid but relies on preload/gasket; B membrane compression set risk; C flexible fold creep/fatigue risk. No hot-safety claim. |
| R14 food-contact | - | - | - | All are unresolved printed/flexible finished articles. Materials and process require independent evidence; no safe claim is made. |
| R15 cleanability | ± | ± | - | A exposes planar valve/grooves; B exposes membrane cassette but has clamp crevices; C folds/cradle are hardest. |
| R16 clogging-residue | + | + | ± | A/B avoid slit valves and use large brushable ports; C has larger lumen but fold/pinch zones can trap residue. |
| R17 manufacture-a1-mini | + | ± | - | A is mostly rigid simple flat/upright parts; B adds membrane/cassette sensitivity; C needs flexible thin-wall boot and more complex assembly. All fit bed size conceptually. |
| R18 assembly | ± | ± | - | A is keyed but has gasket/preload; B membrane orientation/preload critical; C cartridge/latch alignment most complex. Listed obtainable non-printed components are not actually defined. |
| R19 repeated-use | ± | - | - | A rotary wear/preload creep; B membrane compression/fatigue; C repeated folding fatigue/permanent set. |
| R20 mass-cost-endoflife | ± | ± | ± | No sliced mass/time yet. Multi-part reusable concepts increase material/part count and end-of-life separation burden versus stock lid; exact trade-off unknown. |
| R21 measurement-adaptability | + | + | ± | A/B valve modules are relatively independent of rim diameter and can be parametric; C packaging/fold geometry is more sensitive to diameter/height changes. |
| R22 misuse-incomplete-assembly | + | ± | ± | A can be close-biased with hard stops/visible indexing; B partial slider and membrane omission need stronger indication; C visibly popped spout helps but pinch completeness is uncertain. |

## 9. Cross-architecture trade-offs

| Trade-off | A rotary planar valve | B slide/peel membrane | C deformable raised spout |
|---|---|---|---|
| Sealing robustness to print error | Moderate if compliant gasket validated; poor if rigid-only | Potentially best because normal compression absorbs flatness error | Uncertain; pinch force depends strongly on boot thickness/material aging |
| Dependence on unapproved flexible/non-printed material | Moderate: gasket/preload seal | High: membrane is central | Very high: boot is both seal and flow passage |
| Cleanability | Moderate; planar and disassemblable but grooves exist | Moderate; open paths but cassette crevice | Weakest due folds/cradle despite smooth-lumen mitigation |
| Drink ergonomics/aroma | Moderate flat trough | Moderate flat trough | Best potential due raised angled spout/nose clearance |
| Print simplicity on A1 mini | Best: rigid shell plus flat disc/covers | Medium: rigid parts straightforward, membrane uncertain | Worst: thin flexible boot/fold fatigue and more assembly |
| Accidental-opening resistance | Good if hard stops/detents are validated | Moderate/good if close-biased slider detent validated | Depends on latch; visible open state helps but re-expansion is a risk |
| Measurement adaptability | Good modular valve deck | Good modular valve deck | More packaging-sensitive |
| Main unresolved physics | Flat-seat leak/wear/creep | Membrane compression set/peel force/residue | Hot fold fatigue, residual trapping, reclose spitting |

## 10. Recommendation

### Primary for next CAD/prototype screening: Architecture A — coaxial rotary planar valve

A is recommended **as the next prototype-screening architecture, not as a validated lid**. It is the most practical to implement in rigid parametric CAD and slice on the A1 mini, has a compact low-profile form, gives a clear one-handed indexed state transition, and can keep the drinking and vent paths geometrically separate. Its flat valve seal is a serious risk, but that risk is concentrated in a testable removable module rather than distributed through the whole drinking spout.

The next CAD iteration should treat the gasket/seat/preload system as the primary experiment, include a close-biased incomplete-rotation geometry, and preserve rim/valve parameters for later measured-cup substitution.

### Backup: Architecture B — linear slide cam with peel-up membrane gate

B is the backup because normal-force compliant sealing is inherently more tolerant of printed flatness error than a rotary rigid seat, and the peel-up motion reduces abrasive wear compared with dragging a membrane across a port. It also provides a simple large liquid flow path. Its membrane material, cassette assembly and compression-set risks are substantial, so it should be advanced if A leaks excessively or if a validated food-contact membrane material/process becomes available.

### Deferred: Architecture C — deformable raised spout

C is ergonomically attractive and may best satisfy mouth/aroma requirements, but it is not recommended as the first prototype because the same flexible boot must seal, flow, survive repeated hot/wet folding, and remain cleanable. Those compounded uncertainties make it a poor first prototype despite its user-experience potential. Revisit it after material and cleaning evidence exists or after A/B ergonomic mockups show unacceptable nose/lip clearance.

## 11. Priority evidence plan and remaining work

No physical or numerical pass/fail conclusion is currently possible. Recommended next evidence, in order:

1. **Freeze reference geometry:** measure at least the minimum cup/rim/seam/ovality and supplied-lid dataset described in `MEASUREMENTS.md:14-37`; preserve uncertainty and sample IDs. Do not substitute a generic 90 mm cup.
2. **Freeze evaluation thresholds:** the draft contract has no absolute pass thresholds (`contract.json:100-101`), so architecture ranking cannot yet be evidence-based.
3. **Select and justify materials:** identify exact printed polymer, optional compliant seal/membrane components, temperature-dependent properties and food-contact pathway. PLA remains calibration-only; no hot-food-contact inference is allowed.
4. **Create parametric CAD for A and then B:** parameterise cup interface, rim latch engagement, valve port locations, vent labyrinth, print-error offsets and cleaning access. Use the +/-0.2 mm dimensional-error envelope as a sensitivity case.
5. **Run geometry/slicing screening locally:** verify bed fit, wall thickness, unsupported overhangs, support intrusion into fluid paths, mass and print time on official A1 mini profiles. This report did not run slicing because it is an architecture scan, not a CAD export task.
6. **Analyze/seal-test before hot use:** begin with analytical flow/pressure checks and cool-liquid physical fit/leak tests under operator control. Only then consider thermal/CFD and operator-approved hot-liquid tests.
7. **Test misuse explicitly:** partial rotation/slide/latch, missing gasket/membrane, reversed cartridge, residue-contaminated seats, blocked vent, tip-over and after-sip reclose.
8. **Assess repeated use and cleaning:** cycle count, wear, retained residue, disassembly time, inspectability and whether all liquid paths can be brushed.

## 12. Externally sourced claims and URLs

Only one external web source was used for a claim in this report:

- Devin CLI subagent documentation, <https://docs.devin.ai/cli/subagents>, accessed 2026-12-05. Claim used: the built-in `subagent_general` profile is documented as using the same model as the parent, while the CLI does not currently label the running subagent's model. This supports inheritance evidence only; it is not backend attestation.

The shared measurement instructions contain McDonald's Australia product/packaging links, but this report makes no dimensional, material or market claim from those pages and did not rely on them for architecture sizing.

## 13. Commands and results

Commands/results relevant to this report:

- `git rev-parse HEAD` -> `4ace30d77601dcfbb85e36bb32c23efe9b1cfbe6`.
- `date -u +%Y-%m-%dT%H:%M:%SZ` -> `2026-12-05T06:48:49Z` at input verification time.
- `sha256sum` on the three shared input files -> hashes exactly as listed in section 3.
- A short Python calculation checked first-order liquid-port velocity and ideal-orifice liquid/air flow magnitudes reported in section 4.2. No file was created.
- `webfetch` of <https://docs.devin.ai/cli/subagents> confirmed the public documentation statement about `subagent_general` model inheritance and the lack of running-model labeling.

No CadQuery export, meshing, CFD, structural solve, slicing or printer operation was performed.

## 14. Deviations, uncertainties and blockers

- **No blocking issue for this worker report.** The bounded conceptual task was completed.
- **Blocking issue for verified design performance:** the reference cup is unmeasured, the stock lid is uncharacterised, functional material is undecided, and pass thresholds are not frozen.
- No competitor submissions or other model folders were inspected.
- No non-printed component is treated as approved. Silicone sheet/membrane examples in this report are candidate classes requiring procurement, compatibility, food-contact and thermal evidence, not sanctioned BOM items.
- No measured McCafé fit, leak-tightness, thermal safety, food-contact suitability, burn safety, superiority over the stock lid, or ranked performance is claimed.

## 15. Owned files changed

Only this owned report file was created:

- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/review/workers/architecture-scan-report.md`

No commit was made.
