# W1 — requirements, prior art, materials and physical test plan

Read `review/briefs/common-header.md` first (same folder); it is part of this brief.

Deadline: return by **2026-12-05T08:55Z**. No solver jobs.

## Owned write paths (RR-relative)
- `RR/research.md`
- `RR/requirements.csv`
- `RR/physical-test-plan.md`
- `RR/review/W1-report.md`

## Tasks
1. **Problems with existing hot-cup lids** (web research; cite real URLs with
   access date 2026-12-05; quote/extract claims briefly). Cover: spills/leaks at
   sip hole, vent and rim; lid pop-off and cup crushing during fitting; drips and
   dribble after sipping; puddling on the deck; glugging / jetting; burn injuries
   (e.g. published burn/scald literature on takeaway cups, Liebeck-type cases only
   if properly cited); nose clearance & aroma; steam; condensation; foam/milk
   residues; recycling/end-of-life of PS/PP/fibre lids in Australia (McDonald's
   Australia packaging page is listed in benchmark/MEASUREMENTS.md). Note which
   current McCafé AU lid type is publicly described (material, fibre vs plastic)
   but **do not** invent its dimensions.
2. **Prior art / principles**: reusable/clip lids (e.g. KeepCup, Stojo,
   Contigo-type autoseal, slider lids), notable redesigns (e.g. the Viora lid,
   Starbucks strawless lid, the "Solo Traveler" lid history), relevant patents
   (Google Patents links) for slider shutters, cam-lock or finger-snap rims,
   vent stand-pipes. State which principles CL-1 borrows and what is new.
   Respect licences; link only.
3. **Materials for the A1 mini at hot-use temperatures**: compare PLA, PETG,
   PCTG, PP, ASA/ABS, TPU (for a possible printed gasket), and nylon on: glass
   transition / HDT (cite manufacturer TDS, e.g. Bambu Lab, Polymaker, Prusament
   datasheets), printability on an open-frame A1 mini (Bambu's own A1 mini
   material compatibility page), creep, hydrolysis, chemical/food-contact
   status (generic resin food-contact statements ≠ finished printed article;
   layer-line bacteria trapping literature). Provide modulus/yield values with
   source and temperature where published; mark missing values unknown.
   Recommend: (a) fit-prototype material, (b) hot-functional candidate, (c)
   what must be tested. Also consider a non-printed silicone O-ring/ gasket
   option (food-grade silicone, obtainable sizes ~ 80–90 mm ID) as conditional BOM.
4. **requirements.csv** with header
   `id,concern,use_case,priority,metric,proposed_threshold,evidence_method,status,notes`
   covering every concern bullet in the master prompt §5 (spill/leak paths,
   drips/condensation/mouth area, flow/air/glug/jet/effort/clearance/aroma/
   handedness/one-hand, steam/pressure/heat/softening/creep/squeeze,
   attach/remove/accidental detachment/crushing/seam/rim variation/wet paper/
   incomplete assembly, residue/clogging/cleanability/small parts, wear/layer
   orientation/print variation/supports/assembly/mass/time/cost/end-of-life).
   ~30–45 rows. IDs like `R-LEAK-01`. Thresholds are *proposed* (contract has
   none) — say so. status = `not_run` for everything (parent updates later).
   Add a short "conflicts" section in research.md (e.g. carry seal vs vent;
   wide spout vs splash; zero insertion force vs retention; reusable vs
   cleanable crevices).
5. **physical-test-plan.md**: executable plan with real cup, stock lid and
   printed CL-1: equipment, sample counts, procedures and acceptance rules
   (proposed), starting with cool water: rim measurement (per MEASUREMENTS.md),
   fit/lock torque, pull-off force (spring scale), carry/tilt/tip-over leak by
   mass (0.01 g scale), drinking flow by timed pour at 30/45/60°, after-sip
   drips, squeeze test, then operator-controlled hot tests at 60/75/90 °C
   with thermocouple, creep/deformation after 30 min, dishwasher/hand-wash
   cycles. Hot tests marked operator-only.

Keep it factual and compact. No invented numbers; unknown stays unknown.
