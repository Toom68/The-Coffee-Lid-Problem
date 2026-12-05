# Requirements, failure-mode, prior-art and materials research report

Parent run: `20261205T064144Z-d5d31d`
Worker task: requirements/materials/prior-art research
Report date/access date: 2026-12-05 UTC
Owned output: `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/review/workers/requirements-materials-report.md`

## 1. Outcome and identity evidence

**Outcome: completed, with major physical-fit and food-contact uncertainties unresolved.** This is a bounded research report only; it is not a verified lid design, legal/regulatory opinion, patent clearance, physical test result or material certification.

**Model identity evidence and limits.** The worker brief states that the required parent model/provider/selector is `swe-2-1-max` on Devin CLI, that parent runtime/config evidence is `configuration_verified` only, that native `subagent_general` is the permitted inheritance route, and that backend attestation is not exposed (`models/swe-2-1-max/runs/20261205T064144Z-d5d31d/review/workers/requirements-materials-brief.md:3-6`). I am executing as the native subagent worker assigned by the parent, but I cannot independently introspect the backend model, provider, resolved checkpoint or inference identity from inside this session. I therefore report identity evidence as **configuration_verified/inherited-route only**, not backend-attested and not independently resolved-identity-verified. No fallback model or external AI service was used.

## 2. Scope controls and local evidence base

I read only the pinned root/engineering documentation, allowed shared-input files, the parent `requirements.csv`, parent `assumptions.md`, and the worker brief. I did not read competitor/model submissions or design folders, did not modify shared files, did not print or commit, and wrote only this owned report path.

Exact local evidence paths used repeatedly below are:

- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/contract.json`
- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/reference-cup.json`
- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/MEASUREMENTS.md`
- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/requirements.csv`
- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/assumptions.md`
- `engineering/toolchain.json` and `README.md`

For readability, later local citations sometimes use the basename aliases `contract.json`, `reference-cup.json`, `requirements.csv` or `assumptions.md`; those aliases refer to the exact paths above rather than any other file.

SHA-256 verification of the three pinned shared inputs matched the worker brief: contract `0f674079d311f9a6a0aeef5788bce85cf53aeb3d1d94e1256613f003d68c79f8`, reference cup `a692fb376bbfda6dd6302fc3daceda002bad20315f05be8913ed6140a2d99918`, toolchain `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c`.

Key local constraints:

- The objective is a complete lid for an unchanged McCafé medium hot paper cup in Australia; the functional material is explicitly undecided and must be justified for the printed part at temperature (`models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/contract.json:5-24`).
- The target printer is a Bambu Lab A1 mini, 0.4 mm nozzle, 1.75 mm filament and 180 x 180 x 180 mm build volume (`contract.json:14-24`; `engineering/toolchain.json:21-34`).
- The contract's 22, 60, 75 and 90 °C temperatures, fill fractions and dimensional-error envelope are screening assumptions, not measured McCafé conditions (`contract.json:71-80`; `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/assumptions.md:5-8`).
- Required cases include upright carry, x/y slosh, 45° tilt-hold, 90° tip-over, drinking at 30/45/60°, after-sip drainage and a 90 °C, 30 min thermal-hold case (`contract.json:81-90`).
- Additional assessments include rim/seam/tolerance/wet compliance, attachment/removal forces, pressure equalisation, blockage/residues, cleanability, assembly/misuse, print defects/repeated use, mass/cost/end-of-life (`contract.json:91-99`). No absolute pass thresholds are frozen (`contract.json:100-106`).
- Every cup measurement and baseline-lid field is null; the file explicitly forbids treating a generic medium/12 oz/90 mm cup as verified (`reference-cup.json:3-40`). The current run's 90 mm rim and related dimensions are assumptions only (`models/swe-2-1-max/runs/20261205T064144Z-d5d31d/assumptions.md:10-27`).
- Wet/hot rim compliance, baseline performance, steam generation, burn risk and food-contact suitability are deliberately unresolved (`assumptions.md:28-32`). The shared measurement guide says to start physical fit/leak checks with cool liquid and to define hot-liquid acceptance criteria before hot tests (`models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/benchmark/MEASUREMENTS.md:39-58`).
- Toolchain success is installation calibration only, not validation of any coffee lid (`engineering/toolchain.json:35-55`; `README.md:45-51`).

## 3. Failure modes of conventional hot-drink lids

Patents below are evidence that a mechanism/problem existed in prior art, **not** instructions, endorsement, or freedom-to-operate analysis.

| Failure mode | Evidence and interpretation | Main requirement IDs |
|---|---|---|
| Slosh-driven jetting/spilling through the sip opening | Walking couples gait motion to liquid slosh. Mayer and Krechetnikov's peer-reviewed experiment attributes spills to interaction among cup motion, low-viscosity liquid dynamics, cup size and walking biomechanics [E1]. A CFD-informed BBC report describes coffee sloshing against the end of a disposable-cup lid, velocity amplification, and a jet through the hole; it notes cup fullness and walking speed as factors [E2]. Therefore a carry-state aperture cannot be assessed as a static hole only. | R01, R05, R11 |
| Vent becomes a leak or froth path | US9833960 explains that slow venting forms a partial vacuum and resistance to drinking, but a small exposed vent can still emit beverage when a full cup is squeezed; it also describes froth bubbling through openings and uses a vent/spill reservoir arrangement [E4]. This is the central venting conflict: enough air capacity to avoid vacuum/glugging, enough hydraulic resistance/tortuosity to avoid leakage. | R02, R06, R11, R16 |
| Rim/cup-seam wicking and lid-interface drips | A 2017 undergraduate conference paper reports coffee migrating along the paper-cup seam to the rim and dripping at the lid/rim interface during tilted drinking [E3]. Evidence quality is lower than peer-reviewed work, but the mechanism is directly relevant and matches the benchmark's requirement to assess cup seam, ovality and wet-paper compliance (`contract.json:91-93`). | R03, R08, R21 |
| Glugging, vacuum-lock and user suction effort | US9833960 states that if air is not vented fast enough, a partial vacuum creates resistance to flow [E4]. Diaphragm-valve prior art explicitly opens a breather path during suction to equalise pressure [E10]. Glugging is therefore not just a beverage-flow problem; it is coupled liquid outflow/air inflow stability. | R05, R06, R11 |
| Steam/trapped-air pressure and squeeze pressure | US8348078 uses a pressure-relief port through a drinking valve head and a separate pressure-relief valve head to equalise pressure across a closed drinking valve [E9]. This shows prior-art recognition that a positively closed hot-liquid lid still needs controlled pressure management. | R02, R11, R13 |
| Mouth discomfort and nose interference | US4589569 says earlier openings could make drinking difficult or uncomfortable because of mouth engagement, and uses an upper-lip recess plus a separate drain opening [E14]. US7959028 criticises flat prior-art lids for unnatural mouth shape and early nose contact that forces head tilting [E15]. Mouth ergonomics is geometric, not cosmetic. | R09, R10 |
| After-sip retained liquid/external drips | US4589569 includes a drain opening to drain the upper-lip recess back into the cup [E14]. Spill-reservoir/baffle patents collect liquid that escapes through drink/vent paths and return or contain it [E4,E5]. Any horizontal well can become a residue/puddle trap if it does not self-drain. | R08, R15, R16 |
| Residue buildup, sticking and inaccessible valve cavities | A beverage-lid application notes that sugars/syrups can build in drink passages and cause moving components to stick; it exposes passage surfaces by disengaging a cartridge for cleaning [E20]. US8091730 makes liquid-contacting valve interiors externally accessible in a cleaning configuration and tethers small parts [E12]. Small passive valves may seal well but create the worst cleaning/misassembly burden. | R15, R16, R18, R19, R22 |
| Retention/removal trade-off | Snap-on bead/wedge rim retention is long-established: US2879935 describes a resilient flange camming over a cup bead into a wedge-shaped pocket for sealing [E13]. The design must retain the lid during tip-over without requiring enough installation/removal force to crush a compliant paper cup; no generic force threshold was found that can substitute for measuring the actual cup/lid pair. | R03, R04, R21 |
| Incomplete closure and ambiguous state | Reclosable-lid prior art uses visible colour/state indication so a user can tell open from closed [E17]. Slider/detent prior art seeks positive open/closed positions and tactile indication rather than an intermediate leaking state [E21]. This directly supports mistake-evident design. | R07, R22 |
| Heat-retention/scald-behaviour conflict | Naik, Lewis and Allison measured black Americano and café latte cooling in ceramic, disposable paper and reusable thermoplastic vessels, with and without lids; cooling was significantly slower for lidded cups irrespective of material, while the authors warn that lidded containers may encourage ambulatory use and scald risk [E19]. Heat retention is beneficial for beverage quality but can prolong scald-capable temperatures. | R12, R01, R05 |
| Aroma suppression | Aroma-enhancing lid patents use larger or concentrated aroma openings near the nose [E16]. Marketing claims about exact sensory percentages were not treated as engineering evidence. The defensible principle is that nose access and headspace/vapour path affect aroma, but larger openings conflict with spill containment and heat retention. | R10, R01, R12 |

## 4. Prior-art mechanisms and engineering principles

| Mechanism | Prior-art examples | Engineering principle and relevance | Key limitations for this project |
|---|---|---|---|
| Splash baffles and tortuous channels | US4322014 places a baffle beneath liquid/air openings; liquid is directed back into the container while drinking flow passes around the baffle and air enters to prevent vacuum [E6]. US4767019 uses a shallow reservoir and narrow vertical opening that deflects vertically sloshing liquid but permits metered flow when tilted [E7]. US9387961 blocks direct liquid paths, uses baffles/channels to break up splashes, and places openings so splash direction is away from the user [E5]. | Passive geometry can provide spill resistance without consuming actuation force or relying on elastomeric valve memory. It is attractive for the carry state and as a first defence even if a positive closure is present. | Tortuous small passages increase residue/clogging and cleaning burden. CFD must include both liquid and air paths; a baffle that stops liquid may also starve venting. |
| Centre/protected vent plus spill reservoir | US6533139 reports that waves hitting side walls can splash out of drink/air holes, uses an arched tube to redirect liquid, and states that a small central air hole reduces wave-driven splash-out [E8]. US9833960 uses a centre vent within a slot and routes escaped beverage to a spill reservoir [E4]. | Vent placement away from the rim/direct wall-impact zone and shielding from direct spray reduces leak probability while preserving air replacement. A reservoir can tolerate small ingress without external dripping. | A reservoir must drain or be inspectable. A central vent can still be submerged during tilt depending on fill/angle. Small holes are blockage-sensitive. |
| Positive drink-valve and separate pressure relief | US8348078 combines a manually actuated drink valve, a pressure-relief port and a pressure-relief valve head [E9]. | A carry state can be positively closed while a controlled vent/relief path prevents pressure build-up. Separating drinking flow and pressure-relief functions reduces dependence on one compromised opening. | More parts, assembly error, actuation force, hot elastomer creep, residue sticking and cleaning burden. Requires visible/tactile state. |
| Diaphragm, slit and duckbill-type valves | US6305570 uses a flexible diaphragm that normally seals the spout and breather hole; suction opens liquid flow and air ingress [E10]. US9151398 uses normally closed slit valves at a spout and vent [E11]. Duckbill/cross-slit/diaphragm valves are also listed as possible one-way beverage-container valves in later patent art [E22]. | Pressure-differential elastomeric valves can remain closed under slosh/inversion yet open during drinking. One moulded compliant element can combine sealing and air admission. | These usually require suction, which may be unsuitable or unsafe for very hot beverages. Slit valves can trap milk/sugar residue, creep with heat/age, tear at slit ends, and be hard to inspect. Printing thin elastomeric valves in TPU is not equivalent to validated moulded silicone valves. |
| Cleanable separable valve architecture | US8091730 uses two elastomeric components whose abutted interlocked geometries define liquid/air passages in use; manual separation exposes liquid-contacting surfaces, and small parts are tethered [E12]. | If a valve is unavoidable, design the cleaning state as part of the mechanism rather than relying on user probing through tiny holes. Tethering reduces loss and incorrect reassembly. | Part count and assembly complexity rise. Elastomer/hard-plastic interfaces can trap liquid unless compression and drainage are controlled. |
| Rolled-rim wedge/snap seal | US2879935 describes a resilient lid flange camming over a beaded rim into a wedge pocket [E13]. Snap peripheral portions are also treated as conventional in US6533139 [E8]. | Circumferential mechanical interference can provide both retention and sealing if radial compliance and rim tolerance are controlled. | Paper rims are oval, seamed, wet and compliant; a stiff FFF snap ring may crush the cup or concentrate stress. A compliant gasket or segmented/flexible geometry may be needed. |
| Mouth/nose ergonomic shaping | US4589569 uses an upper-lip recess and smooth lower-lip side wall [E14]. US7959028 uses a deeper well/geometry to reduce unnatural lip shape and nose contact [E15]. | Ergonomics must be a CAD constraint: lip seal land, nose clearance at drinking angles, symmetric left/right use, and no sharp printed edges. | Larger wells and raised spouts can increase print height/material, trapped liquid, and nose/steam exposure. |
| Aroma opening/concentrator | US9603471 uses a mouth opening plus a larger aroma opening and concentrator channeling aroma toward the nose [E16]. | Aroma can be treated as a design function separate from liquid flow. | Larger vapour openings are direct leak/heat-loss paths. Aroma features should not be in the primary liquid splash line. |
| State indication and detents | US7156251 discloses visible colour indication of open/closed lid state [E17]. Slider-lid art uses positive positions/intermediate resistance or tactile feedback [E21]. | A fail-safe closure should make partial closure visibly or tactilely obvious; accidental opening resistance and deliberate actuation are coupled. | Colour inserts increase parts. Printed detents wear and are temperature/creep sensitive. |
| Capillary guide/corner flow | US9962024 uses a continuous tapering interior corner to create capillary force and deliver liquid in low/near-zero gravity while retaining an open top for aroma [E18]. | Capillary channels can move or retain liquid passively and may inform controlled wetting/drainage geometries. | That patent's use case is microgravity, not a terrestrial disposable coffee lid. On Earth, small capillary gaps may retain dirty liquid, defeat drainage, and worsen cleaning; use capillary ideas only with test evidence. |

## 5. Hot-use material evidence for FFF printed lids

### 5.1 Cross-cutting interpretation limits

1. **HDT is not a maximum service temperature.** ISO 75-1 states that deflection-under-load results do not necessarily represent maximum applicable temperatures and are not intended for design analysis or endurance prediction at elevated temperature [M13]. ASTM D648 similarly restricts use of data to applications whose time, temperature, loading and fibre-stress conditions are similar to the test [M14]. Therefore all HDT values below are screening evidence, not proof of hot-coffee suitability.
2. **Filament/resin compliance is not finished-print suitability.** Australia's Standard 3.2.2 requires packaging material to be fit for intended use, unlikely to cause food contamination, and used without likelihood of contamination during packaging [M15]. FSANZ says leaching depends on direct/indirect contact, food type, time/temperature/humidity, heating, cleaning/sanitising and reuse [M16]. Standard 1.1.1 also addresses articles/materials in contact with food being swallowed or causing bodily harm/distress/discomfort [M17].
3. **FFF surfaces and process history matter.** Oklahoma State Extension recommends food-contact part designs with smooth crevice-free surfaces, simple disassembly, visible surfaces and self-drainage, and warns that high-temperature washing can damage parts depending on material [M18]. Polymaker's food-safety guidance warns that compliant filament does not automatically make the finished FDM print food safe because layer lines trap residue, printer hardware can contaminate the print, pigments/additives matter, and heat/washing can deform or degrade prints [M19].
4. **A1 mini process envelope matters.** Bambu lists PLA, PETG, TPU and PVA as ideal supported materials; ABS, ASA, PC, PA, PET and fibre-reinforced polymers are not recommended on the A1 mini [M20]. PP is not in the ideal list, and PP normally needs specialised adhesion strategies [M7,M20].

### 5.2 Material-by-material findings

| Material | Hot/structural evidence | Food-contact evidence | Implication for this lid |
|---|---|---|---|
| PLA | General-purpose Ingeo 4043D has glass transition 55-60 °C and heat-distortion temperature about 55 °C at 0.45 MPa in the cited datasheet; these are resin/form datasheet values, not a finished FFF lid value [M2]. NatureWorks' high-heat 3D870 filament grade also has Tg 55-60 °C; its reported HDT 75-85 °C at 0.45 MPa applies to printed 100%-infill specimens annealed at 110 °C for 20 min, not ordinary unannealed PLA [M3]. | NatureWorks says as-supplied 4043D and other grades have food-contact compliance including US FCN 178 for all food types under conditions of use B-H and EU raw-material compliance [M1]. FDA condition B is boiling-water sterilised and C is hot-filled/pasteurized above 150 °F [M22], but the notification is manufacturer/substance/use-specific [M23]. This does not certify a random pigmented filament, contaminated nozzle, or printed lid. | Suitable for dimensional calibration and perhaps cold fit prototypes. It is a weak candidate for a functional hot lid at the benchmark 75/90 °C cases unless a specific high-heat filament, annealing, dimensional compensation and physical creep/seal testing are all validated. Even then food-contact suitability remains unproven. |
| PETG | Polymaker PolyLite PETG reports Tg 81 °C, Vicat 84 °C, HDT 75 °C at 1.8 MPa and 78 °C at 0.45 MPa; printed specimen Young's modulus is about 2.1 GPa in X-Y and 1.9 GPa in Z, with Z tensile strength lower than X-Y. The datasheet explicitly says values are reference-only, vary with printing conditions, and are not design specifications [M4]. | Fillamentum declares particular PETG filament colours compliant with EU/FDA frameworks, but its declaration also states migration limits for the final article must be determined [M5]. This is exactly the required distinction between feedstock and finished printed article. | Best near-term prototype compromise because it is an ideal A1 mini material with printed-specimen data available, but the benchmark 90 °C thermal-hold case is above its reported HDT values. Snap force, valve seats and rim retention may relax or creep. Any hot-use claim needs thermal structural testing at the actual load, not just material datasheet citation. |
| PP | Braskem/Xtellar FL105PP printed specimens report density 0.89 g/cm³, Young's modulus 1020 MPa, flexural modulus 840 MPa, deflection temperature 93 °C at 0.455 MPa and Vicat 130 °C [M6]. This is close to, not comfortably above, the 90 °C benchmark thermal case. Spectrum's more flexible PP reports Vicat 103 °C but only 400 MPa flexural modulus [M8], illustrating that “PP” covers very different stiffness formulations. | Spectrum PP is an example of a filament whose datasheet claims food-contact compliance plus dishwasher/microwave suitability [M8], but that claim is formulation-specific. Exact resin, colour, additives and final migration/cleanability still control suitability. No generic PP spool should be treated as certified for this printed hot lid. | Architecturally attractive because chemical resistance, low density, fatigue resistance and potential watertightness fit a lid. But it is much less stiff than PETG, needs exact formulation selection, and print reliability is a major risk: Braskem's guide says traditional adhesives used for PLA/ABS do not properly adhere PP and recommends PP-specific adhesion plus substantial brim [M7]. Not an officially ideal A1 mini material [M20]. |
| PA/nylon | Ultimaker Nylon reports printed-specimen HDT 89.2 ± 5.6 °C at 0.455 MPa, Vicat 169.6 °C, Tg 55.1 °C and melting 188.4 °C, but the same datasheet lists food contact and applications above 89 °C as non-suitable [M9]. PolyMide CoPA reports Tg 66 °C, melting 189 °C, Vicat 180 °C, HDT 70 °C at 1.8 MPa and 111 °C at 0.45 MPa, with moisture-conditioned testing highlighted [M10]. | Food-contact suitability is highly grade- and process-specific. Ultimaker's common nylon is explicitly non-suitable for food contact [M9], so no generic PA spool should be treated as qualified. | Not a preferred A1 mini architecture material: Bambu does not recommend PA on this open printer [M20], nylon is hygroscopic, wet properties can drop, and exact food-contact/thermal claims are highly grade-specific. It may remain a fallback only if a verified compatible filament and process are tested. |
| TPU | Ultimaker TPU 95A is strong in elongation and layer bonding but reports HDT only 50.3 ± 1.1 °C at 0.455 MPa, Vicat 115.7 °C, and is listed as non-suitable for food contact and temperatures above 116 °C [M11]. Other TPU formulations differ; some specialty filaments claim food/skin-contact regulatory statements, but final-article migration and hot cleaning still need validation [M12]. | Common technical TPU should not be assumed food-contact safe. Specialty compliant TPU may exist, but claims are formulation/colour/process-specific. | Best viewed as a possible low-stress compliant gasket/valve element if an exact certified SKU is sourced and thermally validated. It is unsuitable as the primary rigid hot lid structure or creep-critical snap feature. A moulded food-grade silicone gasket may be more credible than printed TPU: one food-grade silicone datasheet reports FDA/3-A/NSF-51 compliance and a -60 to 205 °C service range, while still leaving final part evaluation to the customer [M21]. |
| Multi-material assemblies | In the evidence reviewed here, no single listed filament was shown to simultaneously demonstrate ideal A1 mini printability, rigidity at 90 °C, verified final-article food-contact suitability, cleanability and end-of-life simplicity. | FSANZ/FDA/EU-style evidence attaches to exact substances/articles/uses, not polymer-family labels [M15-M17,M23]. | A rigid PP or PETG body plus a separately obtained food-grade silicone sealing element is a plausible research direction, but multi-material construction worsens assembly, cleaning, recycling and misuse risks. The BOM must explicitly justify every non-printed component. |

### 5.3 Cleaning/reuse evidence

- Oklahoma State Extension's food-contact design principles are directly applicable architecturally: eliminate crevices/niches where soils collect, make assembly/disassembly simple, keep surfaces visible, avoid flaky coatings and slope surfaces for self-drainage [M18].
- A 2025 dishwasher study of printed food-contact objects made from Polymaker PETG and NonOilen found dishwasher cleaning reduced bacterial load better than hand washing in its setup, but dishwasher exposure significantly affected mechanical properties and HDT for both materials [M24]. This is a single study, not a qualification of this lid; it does show that “dishwasher safe” cleaning claims and repeated-use structural claims are coupled.
- Patent prior art independently recognises sticky sugar/syrup residue in moving drink passages and the need for cleanable separable valves [E12,E20].

## 6. Ranked requirements/conflicts that should drive architecture selection

1. **R03/R04/R21 rim interface, retention and measurement adaptability.** The actual McCafé rim is unknown. Architecture selection should start from a parameterisable, compliant rim/seal system that tolerates ovality, seam step, wet compliance and print dimensional error without crushing paper. This outranks decorative drink geometry.
2. **R01/R02/R11 carry containment versus pressure equalisation.** The hardest fluid conflict is sealing liquid during slosh/tilt/tip-over while still venting steam/air and avoiding vacuum. A passive tortuous path alone may not satisfy both; a positive carry/drink state separation should be considered.
3. **R05/R06 drinking flow versus anti-spill closure.** Drinking needs continuous liquid outflow and continuous air ingress. Valves or baffles that make carry safe can cause suction effort, glugging, jetting or unsafe mouth-sealed suction if poorly sized.
4. **R13/R14 hot material/food contact versus R17 A1-mini manufacturability.** PETG prints easily but is thermally marginal at 90 °C; PP is thermally/chemically promising but difficult to print and less stiff; PA is printer/process unfriendly; TPU is compliant but weak under heat; PLA is calibration-grade unless specially validated. No material choice is evidence-free.
5. **R15/R16 cleanability/clogging versus small valves, baffles and capillary features.** The most spill-resistant mechanisms often create the worst milk/sugar residue traps. Any channel too small to inspect or wipe should be treated as a failure risk, not a free passive feature.
6. **R07/R22 deliberate one-handed transition versus accidental/incomplete opening.** Positive detents/state indication and mistake-evident assembly are architectural requirements, not final cosmetic additions.
7. **R08/R10/R12 drainage/aroma/heat retention versus containment.** Wells help ergonomics/aroma and capture small spills, but can pool liquid. Open aroma paths improve sensory access but increase heat loss and leak area.
8. **R09 mouth ergonomics versus compact print geometry.** Nose/lip clearance and smooth lands may require a raised spout/well that is harder to print cleanably and may distort under heat.
9. **R18/R19 assembly/repeated use versus mechanism sophistication.** Every additional valve, seal, slider and hinge adds misassembly, wear, residue and end-of-life burden. Mechanism count must buy measurable performance.
10. **R20 mass/cost/end-of-life.** Multi-material construction and thick safety margins increase mass/print time and reduce recyclability. This is secondary to burn/spill/food-contact safety but must be reported, not hidden.

## 7. Requirement-by-requirement mapping

All local requirement citations are to `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/requirements.csv`.

| ID and local evidence | Research-informed implication |
|---|---|
| R01 `requirements.csv:2` | Slosh is resonant/transient and can amplify through exposed openings [E1,E2]. Prefer a positively closed carry state or deeply baffled indirect path; test x/y slosh separately. |
| R02 `requirements.csv:3` | Vent must have enough air capacity but cannot be an exposed pinhole leak path [E4]. Consider central/protected placement, anti-splash geometry and a cleanable one-way air feature only if justified. |
| R03 `requirements.csv:4` | Rim leakage is coupled to paper seam, wet compliance, ovality and dimensional tolerance [E3]; measure actual samples and avoid stiff point-contact snap geometry. |
| R04 `requirements.csv:5` | Wedge/snap retention is established prior art [E13], but no generic force target is defensible. Measure insertion/removal/retention and cup crushing on the real cup. |
| R05 `requirements.csv:6` | Controlled drinking requires a drink geometry that avoids direct jetting and sudden mouth-concentrated flow. Side-entry wells/baffles are relevant [E5], but sizing requires flow testing. |
| R06 `requirements.csv:7` | Air replacement should be continuous and independent of liquid outflow where possible; diaphragm art shows coupled suction-venting, but that approach can increase suction effort [E10]. |
| R07 `requirements.csv:8` | A slider/valve needs positive open/closed states, tactile feedback and resistance to accidental transition [E17,E21]. Actuation force must be measured hot and after residue exposure. |
| R08 `requirements.csv:9` | Recesses/wells must drain back into the cup or be externally visible; US4589569 explicitly provides a drain for the lip recess [E14]. |
| R09 `requirements.csv:10` | Include upper-lower lip lands, nose clearance and left/right symmetry as hard CAD constraints [E14,E15]. FFF layer edges on mouth-contact lands are a comfort/food-contact concern. |
| R10 `requirements.csv:11` | Aroma can be addressed with nose-proximate vapour volume/opening [E16], but it conflicts with spill/heat performance; treat as secondary and do not enlarge openings without carry closure. |
| R11 `requirements.csv:12` | Closed hot lids need deliberate pressure management [E9]. Model squeezing/heating and condensation, not just steady drinking. |
| R12 `requirements.csv:13` | Lids slow cooling [E19]; therefore avoid large permanently open vapour area if heat retention is desired, but disclose scald-risk/user-behaviour trade-off. |
| R13 `requirements.csv:14` | PETG/PLA are marginal or weak at 75-90 °C; PP is closest among common candidates but low-stiffness and print-sensitive; HDT values are screening only [M2-M14]. Physical creep/seal testing at temperature remains essential. |
| R14 `requirements.csv:15` | No finished printed article can currently be claimed food-contact safe. Need exact SKU declarations, printer/material hygiene controls, migration assessment and cleaning validation consistent with Australian requirements [M15-M19]. |
| R15 `requirements.csv:16` | Favour exposed smooth surfaces, rounded internal corners, self-draining slopes and non-destructive disassembly [M18]. Tether small valve parts [E12]. |
| R16 `requirements.csv:17` | Froth, milk, sugar and syrup can block or stick small critical passages [E4,E20]. Passive baffles/valves need blockage sensitivity cases and minimum inspectable passage dimensions. |
| R17 `requirements.csv:18` | A1 mini ideally supports PLA/PETG/TPU, not PA; PP needs special adhesion/process development [M7,M20]. Orient rim clips/valve features so layer direction does not become the weak separation plane. |
| R18 `requirements.csv:19` | Assembly must expose incorrect orientation and use only obtainable components. Separable valve prior art shows both feasibility and burden [E12]; a purchased food-grade silicone seal may be more credible than an unvalidated printed elastomer [M21]. |
| R19 `requirements.csv:20` | Heat, dishwasher exposure and cyclic detents/valve slits can degrade mechanical performance [E20,M24]. Include repeated-use and post-cleaning force/leak tests. |
| R20 `requirements.csv:21` | PP is light and potentially single-polymer if no silicone/other parts are used, but print failure waste may dominate prototypes. Multi-material valves complicate end-of-life. No quantitative mass/cost claim is yet justified. |
| R21 `requirements.csv:22` | Because all shared cup dimensions are null, rim diameters/profile, compliance, volume and fill plane must remain independent parameters. Do not hard-code the 90 mm assumption as architecture (`assumptions.md:10-27`). |
| R22 `requirements.csv:23` | Use visible/tactile open/closed indication, asymmetric mistake-proof valve installation, and partial-closure leak testing [E17,E21]. A valve hidden inside the lid is a misuse/cleaning hazard unless its state is externally evident. |

## 8. Implications for design

1. **Use a two-state architecture.** A carry state should be positively closed or at least deeply baffled; a drink state should deliberately open separate liquid and air paths. Do not expect one fixed pinhole to satisfy carry, venting and drinking.
2. **Layer the spill defences.** First, shape the underside to avoid direct wall-impact alignment with openings; second, use side-entry/tortuous paths and a reservoir that drains back; third, use positive closure for carry. Passive geometry should remain functional if the user forgets the closure only to the extent feasible, but partial-closure behaviour must be measured.
3. **Separate liquid-out and air-in functions.** Air ingress should not depend on intermittent bubbling backward through the same small liquid slot if glugging is a core metric. A protected central or high-island vent with a tortuous liquid barrier is a promising starting concept, subject to CFD/physical tests.
4. **Treat the rim as the primary structure.** Use continuous circumferential sealing plus mechanical retention, but decouple seal compliance from rigid body stiffness. A compliant gasket, flexible element or segmented snap may be needed; verify against wet paper compliance rather than assuming a rigid 90 mm ring.
5. **Avoid uninspectable capillary/valve cavities.** If capillary, duckbill, slit or diaphragm concepts are used, they must open for cleaning or be replaceable. A permanently hidden thin slit in hot printed TPU is a high-risk architecture.
6. **Design the after-sip state as a real state.** Sloped external surfaces, drainback slots, no mouth-contact puddles, and no horizontal residue shelves should be explicit CAD constraints.
7. **Prototype material ladder.** Use ordinary PLA/PETG for geometry and cold-fit iteration; separately evaluate exact PP and/or explicitly declared food-contact PETG candidates for hot structural function; consider a purchased food-grade silicone gasket if compliant sealing dominates. Do not mix materials unless the performance benefit is worth assembly/end-of-life cost.
8. **Validate hot creep at the feature level.** A datasheet HDT does not prove a snap ring or valve seat. Measure seal compression, retention force, deformation and leak after exposure at the contract's hot cases.
9. **Freeze measurements before performance claims.** Actual McCafé rim profile, baseline lid behaviour, sample count, fill plane and pass thresholds remain mandatory before any comparative or physical-fit claim.
10. **Keep misuse visible.** External state indication, positive detents, asymmetric valve installation and a partial-closure leak case should be in the first architecture rather than retrofitted.

## 9. Uncertainties and remaining work

- No actual McCafé Australia cup dimensions, rim compliance, baseline lid or measured serving temperatures exist in the shared inputs. All fit and comparative performance claims remain unverified.
- No absolute pass/fail thresholds are frozen; this report cannot rank architectures numerically.
- Patent search was bounded and illustrative, not exhaustive and not a freedom-to-operate or patentability review.
- The walking-slosh study used open cups/mugs rather than this exact McCafé cup/lid pair; use it as mechanism evidence, not a quantitative acceptance model.
- The cup-seam drip paper is undergraduate conference evidence and Starbucks-specific; use it as a warning mechanism requiring local measurement, not a general quantitative fact.
- Material datasheets use different test methods, print orientations, specimen preparation and formulations. Values cannot be compared as exact design allowables. No selected spool, colour, batch or printer nozzle/history exists yet.
- No migration, extraction, microbial, dishwasher, hot-creep, valve-cycle or food-contact testing has been performed.
- Public evidence on actual attachment/removal forces for this cup/lid interface was not found; physical measurement remains necessary.
- Burn injury, anthropometric lip/nose variation and one-handed usability require human-factors evaluation beyond this desk research.

## 10. Commands/results, deviations and owned files changed

Commands/results:

- `pwd && ls -la`: confirmed workspace `/c/Users/tomy/orca/workspaces/coffee-lid-problem/mojarra`; directory listing only.
- `find models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs -type f -maxdepth 5 -print`: identified permitted shared-input files.
- `date -u +%Y-%m-%dT%H:%M:%SZ`: returned `2026-12-05T06:48:29Z`; external access dates are reported as 2026-12-05.
- A shell pipeline attempting PDF text extraction from the walking-coffee PDF did not yield usable text (`/dev/stdin` unsupported by the local `pdftotext` route); web-search snippets and DOI metadata were used instead. No persistent PDF/temp artifact was intentionally created.
- `test -e models/swe-2-1-max/runs/20261205T064144Z-d5d31d/review/workers/requirements-materials-report.md`: report path was absent before writing.
- `sha256sum` on the three permitted shared-input files returned the same hashes listed in the worker brief; the values are reproduced in Section 2.
- A Python validation pass over this report found no missing or unused `[E##]`/`[M##]` source labels, no remaining abbreviated evidence-path shorthand, and 22 requirement rows.

Deviations: none known. I did not use nested delegation, modify shared files, commit, print, purchase anything or connect to a printer. I did list the parent run directory while locating the allowed files, but did not read non-permitted file contents.

Owned files changed: only this report file. No commit was made.

## 11. External sources

All web sources accessed 2026-12-05.

### Failure modes and prior art

- [E1] H. C. Mayer and R. Krechetnikov, “Walking with coffee: Why does it spill?”, *Physical Review E* 85, 046117 (2012), DOI https://doi.org/10.1103/PhysRevE.85.046117 ; author-hosted PDF https://www.math.ualberta.ca/~rkrechet/files/publications/pre2012.pdf
- [E2] BBC News, “Why does coffee shoot out of the lid of your cup?” (2015), https://www.bbc.com/news/magazine-33988220
- [E3] Angel Chukwu, “Design Optimization Of Disposable Coffee Cups”, NCUR 2017 PDF, https://libjournals.unca.edu/ncur/wp-content/uploads/2021/07/2213-Chukwu-Angel-FINAL.pdf
- [E4] US9833960B2, “Spill resistant disposable travel cup lid”, https://patents.google.com/patent/US9833960B2/en
- [E5] US9387961B2, “Splash and spill resistant lid”, https://patents.google.com/patent/US9387961B2/en
- [E6] US4322014A, “Splash-proof container and cover”, https://patents.google.com/patent/US4322014A/en
- [E7] US4767019A, “Splash resistant cup lid”, https://patents.google.com/patent/US4767019A/en
- [E8] US6533139B2, “Splash proof lid assembly”, https://patents.google.com/patent/US6533139B2/en
- [E9] US8348078B2, “Leak proof drinking lid with pressure relief”, https://patents.google.com/patent/US8348078B2/en
- [E10] US6305570, “Closure assembly for a drinking vessel”, https://patents.google.com/patent/US6305570
- [E11] US9151398B2, “Valve for a sippy cup”, https://patents.google.com/patent/US9151398B2/en
- [E12] US8091730B2, “Readily cleanable spill-resistant drinking vessel and valve”, https://patents.google.com/patent/US8091730B2/en
- [E13] US2879935A, “Resilient paper covers for containers and method of manufacture”, https://patents.google.com/patent/US2879935A/en
- [E14] US4589569A, “Lid for drinking cup”, https://patents.google.com/patent/US4589569A/en
- [E15] US7959028B2, “Lid for beverage containers”, https://patents.google.com/patent/US7959028B2/en
- [E16] US9603471B2, “Beverage lid cover for enhancing aroma”, https://patents.google.com/patent/US9603471B2/en
- [E17] US7156251, “Reclosable container lid”, https://patents.google.com/patent/US7156251
- [E18] US9962024B2, “Capillary beverage cup”, https://patents.google.com/patent/US9962024B2/en
- [E19] A. Naik, C. J. Lewis, K. P. Allison, “Temperature dissociation of liquids in reusable thermoplastic containers—An eco-friendly scald risk?”, *Burns* 2019, DOI https://doi.org/10.1016/j.burns.2019.07.013 ; PubMed https://pubmed.ncbi.nlm.nih.gov/31371231/
- [E20] US20090159595A1, “Beverage container lid”, https://patents.google.com/patent/US20090159595A1/en
- [E21] US20240262581A1, “Lid assembly with a slider for beverage container”, https://patents.google.com/patent/US20240262581A1/en
- [E22] US11975896, “Beverage container lid with selectable drinking mode”, https://patents.google.com/patent/US11975896

### Materials, food contact and printability

- [M1] NatureWorks, Regulatory Affairs / food packaging materials compliance, https://natureworksllc.com/resources/regulatory-affairs
- [M2] NatureWorks Ingeo 4043D 3D-printing monofilament Technical Data Sheet (hosted copy), https://www.eumakers.com/pub/media/technical_sheets/EUMAKERS_TDS_PLA_Filament_DataSheet.pdf
- [M3] NatureWorks Ingeo 3D870 Technical Data Sheet, https://natureworksllc.com/getContentAsset/ac36d91b-1b72-48f5-b75c-d607d6f04b91/53ffd608-340f-457b-b656-6b8cc0000bd4/TechnicalDataSheet_3D870_monofilament.pdf?language=en
- [M4] Polymaker PolyLite PETG technical datasheet page, https://wiki.polymaker.com/polymaker-products/more-about-our-products/documents/technical-data-sheets/petg-pet/polylite-tm-petg
- [M5] Fillamentum PETG Product Compliance Declaration, https://filament2print.com/en/index.php?controller=attachment&id_attachment=2619
- [M6] Braskem/Xtellar FL105PP datasheet, https://www.igo3d.com/mediafiles/Sonstiges/Braskem/FL105PP/Braskem_3D_Printing_Data_Sheet_-_FL105PP_Final_New.pdf
- [M7] Braskem Polypropylene Filament Printing Guide, https://www.braskem.com/portal/usa/arquivos/3DPrinting/Braskem%20Polypropylene%20Filament%20-%20Printing%20Guide_EN.pdf
- [M8] Spectrum PP technical datasheet, https://spectrumfilaments.com/wp-content/uploads/2025/11/en_tds_spectrum_pp.pdf
- [M9] Ultimaker Nylon technical datasheet, https://um-support-files.ultimaker.com/materials/2.85mm/tds/NYLON/Ultimaker-Nylon-TDS-v5.00.pdf
- [M10] Polymaker PolyMide CoPA technical datasheet, https://assets.spoolscout.com/tds-sds/polymaker/tds/polymaker-nylon-polymide-copa-tds-v5.4-2024-11.pdf
- [M11] Ultimaker TPU 95A technical datasheet, https://um-support-files.ultimaker.com/materials/2.85mm/tds/TPU-95A/Ultimaker-TPU95A-TDS-v5.00.pdf
- [M12] Recreus Filaflex 95A technical datasheet (specialty TPU example with food/skin-contact regulatory statement), https://www.comprise.de/pdf/FILAFLEX-95A_TECHNICAL-DATA-SHEET_TDS_2025.pdf
- [M13] ISO 75-1:2020 abstract, “Plastics — Determination of temperature of deflection under load”, https://www.iso.org/standard/77576.html
- [M14] ASTM D648 significance/scope summary, https://store.astm.org/standards/d648
- [M15] Australia New Zealand Food Standards Code, Standard 3.2.2, clause 9, https://www.legislation.gov.au/F2008B00576/latest/text
- [M16] FSANZ, “Food packaging”, https://www.foodstandards.gov.au/business/food-safety/food-packaging
- [M17] Australia New Zealand Food Standards Code, Standard 1.1.1, especially 1.1.1—10/11, https://www.legislation.gov.au/F2015L00383/2025-09-02/2025-09-02/text/original/epub/OEBPS/document_1/document_1.html
- [M18] Oklahoma State University Extension FAPC-244, “3-D Printed Parts for Food Contact”, https://extension.okstate.edu/fact-sheets/print-publications/fapc-food-and-agricultural-products-center/3-d-printed-parts-for-food-contact-fapc-244.pdf
- [M19] Polymaker, “Food Safety”, https://wiki.polymaker.com/polymaker-products/more-about-our-products/safety-in-3d-printing/food-safety
- [M20] Bambu Lab A1 mini technical specifications and FAQ, https://bambulab.com/en-us/a1-mini/tech-specs ; https://wiki.bambulab.com/en/a1-mini/manual/faq
- [M21] Marco Rubber S1189 food-grade silicone datasheet, https://www.marcorubber.com/downloads/Marco-Material-Datasheet-S1189.pdf
- [M22] FDA, “Food Types & Conditions of Use for Food Contact Substances”, https://www.fda.gov/food/packaging-food-contact-substances-fcs/food-types-conditions-use-food-contact-substances
- [M23] FDA guidance, “Preparation of Food Contact Substance Notifications”, https://www.fda.gov/media/153218/download
- [M24] “Investigating the effect of dishwasher on 3D printed food-contact material”, DOI https://doi.org/10.1556/446.2025.00174
