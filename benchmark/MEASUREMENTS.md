# Establishing the McCafé reference cup

The target is the medium **hot paper cup**, together with the lid supplied with
that sample. Australia is the working market assumption. Record the actual
market, restaurant/region, collection date and any packaging/supplier markings.
Keep the physical reference identifiable across measurements and tests.

McDonald's [Australian medium latte page](https://www.mcdonalds.com/au/en-au/menu/mccafe-drinks/latte-medium.html)
helps identify the product category; it does not establish a measured rim
profile for this experiment. Its [packaging page](https://www.mcdonalds.com/au/en-au/about-us/our-impact/our-planet/packaging-and-waste.html)
also describes packaging changes. Do not substitute another market, an older
lid or a generic cup based only on a matching size label.

## Smallest useful measurement set

Use several samples if available, preferably at least three. Record instrument
type, resolution, method and uncertainty. Apply low caliper force to paper and
do not confuse compression under the instrument with dimensional tolerance.

1. Measure maximum outside rim diameter in multiple directions, including near
   the seam, and record the observed minimum/maximum across samples.
2. Measure the inside opening and the rolled rim's radial/axial profile. A
   scaled section/profile is more useful than a diameter alone. Record the
   coordinate origin and any cut-section distortion if a sacrificial sample
   is used.
3. Measure the outside neck below the roll at stated depths, wall taper, cup
   height, seam step/ovality and accessible wall/bottom thickness.
4. Establish the usable internal volume and a repeatable fill plane. Beverage
   serving volume and foam level are different quantities from cup capacity.
5. Characterise the supplied lid: material/markings, mass, rim interface,
   sip/vent geometry, attachment/removal behaviour and operating states.

Photographs with a ruler in the same plane help identify features and check
transcription. Perspective photographs are not precision measurements. Keep a
profile CSV or CAD reference alongside measurement notes and sample IDs where
possible. Distinguish instrument readings, geometric reconstructions and
assumed values.

## Behaviour that geometry alone does not establish

Record changes after wetting, hot filling, cooling and ordinary handling where
the operator can measure them appropriately. Cup compliance, seam variation,
rim softening, friction, surface wetting and the printed lid's roughness can
affect performance. Unknown material behaviour should stay unknown in the
shared record until supported by data; do not assign precise stiffness or
friction merely to make a simulation run.

Characterise baseline carrying leakage, drinking flow, post-sip drips and
attachment/retention under the same agreed conditions as the candidate. Keep
time traces or measured quantities, sample counts, instrument resolution,
uncertainty and the actual test method. A manufacturer's generic material
description is not a test of this cup/lid pair.

Start physical fit/leak checks with cool liquid. Printing and hot-liquid tests
are operator-controlled actions outside an autonomous agent's local simulation
authorisation. Define the physical setup and acceptance criteria before using
hot liquid. These notes are a measurement plan, not a claim that tests have
already taken place.

## Freezing the shared reference

The organiser enters traceable values and paths in `reference-cup.json`, keeps
raw notes/assets, and records the source/uncertainty for every field. Null means
not established. Fields describing profiles or behaviour may reference a
structured object/file rather than an invented single number.

Review the measurements, commit them once for the cohort, and distribute the
same file hash and baseline to every participant. Later corrections require a
versioned change and explicit decisions about repeating affected runs.

Until then, models may create parametric, provisional concepts in their own
folders. They must identify assumed dimensions, preserve adjustable parameters,
and leave actual McCafé fit and comparative ranking unverified.
