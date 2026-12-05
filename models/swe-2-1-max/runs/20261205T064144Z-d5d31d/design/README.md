# Candidate v01 — rotary planar twin-port valve lid

Status: **provisional architecture for screening**, not a validated or measured-fit design.

## Operating concept

The candidate is a reusable/hybrid multi-part printed lid using a low-profile rotary planar valve:

1. `lid_body` snaps over the unchanged cup rim with a segmented PETG skirt. A separate printed TPU rim insert is intended to improve compliance and sealing against the rolled rim. The rim dimensions are currently assumptions because no McCafé reference measurements exist.
2. A thin printed TPU `valve_gasket_tpu` sits on the lid deck. It has aligned liquid and vent holes with raised local sealing lips.
3. A rigid PETG `rotary_dial` compresses the gasket. In the drinking state its large liquid slot aligns with the body's liquid port while a separate vent hole aligns with the body's vent port. The open top trough carries liquid toward the mouth edge.
4. Rotating the dial 45° moves both ports out of alignment so the dial lands cover the gasket holes. This synchronised closure is intended to reduce carry leakage and prevent a state where liquid flows but air cannot enter.
5. A capped side-exit vent tower remains as a pressure-equalisation path in the closed state. This is a compromise: it reduces completely sealed steam pressure but may leak in tip-over. It is one of the principal unresolved design risks.
6. The dial has a slotted compliant pilot hub that is intended to snap into the body socket and retain the rotating assembly while allowing disassembly for cleaning. Snap retention and repeated-use durability are unverified.

## Intended state transitions

- **Carry/closed:** dial rotated 45° counter-clockwise from drinking alignment; liquid and vent valve ports covered; side-exit tower still provides limited pressure equalisation.
- **Drinking/open:** dial rotated 45° clockwise into the shown alignment; liquid slot and vent hole align; user drinks from the trough edge at positive x.
- **Cleaning/disassembly:** dial is pulled upward with its compliant hub flexing; gasket and rim insert lift out. Every liquid-contact face is intended to be accessible, but actual cleanability needs physical testing.

## Why this architecture was selected for first implementation

Compared with duckbill membranes, hidden spool valves and hinged spouts, this architecture uses large visible ports, flat printable surfaces, no commercial spring or membrane, and can be disassembled without tools. Its main weakness is sealing reliability at printed planar interfaces and actuation friction under gasket compression. Those weaknesses are explicit test targets rather than assumed solved.

## Non-printed components

None in v01. This does not mean the design is food-safe or validated; it only means the prototype BOM currently uses printed PETG and TPU parts.

## Major unresolved risks

- Actual McCafé rim geometry and wet/hot paper compliance are unknown.
- Printed planar face-seal leakage, required compression, actuation torque and wear are unknown.
- PETG/TPU hot-coffee performance, creep and finished-article food-contact suitability are unresolved.
- The pressure-relief tower is a leak path in tip-over; a fully closed valve without relief is a steam-pressure risk. This conflict has not been solved.
- The vent tower is small and may clog or trap residue; it requires redesign or evidence before any physical hot use.
- No numerical comparison with the real stock lid is possible yet.

## Onshape import

An Onshape-oriented package is available at `exports/onshape/coffee-lid-candidate-v01-onshape.zip`. It contains AP214 STEP files in millimetres for closed/open/exploded assemblies, individual parts, parameters and import notes. CadQuery/OpenCascade readback validation passed for every STEP file; see `evidence/onshape-package-v01.json`. That validation proves local STEP readability only, not a cloud-side Onshape import result. Import the zip or an individual STEP file into Onshape and keep units as millimetres.
