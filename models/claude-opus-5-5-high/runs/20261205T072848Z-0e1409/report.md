# CL-1 "Twist-Lock Shutter Lid" — technical report

Run `20261205T072848Z-0e1409`, model `claude-opus-5-5-high`, design revision
**v2.0** (`design/params.py`, sha256 `88d32ca6…e8217`, design commit `742b0ab`).
Verdict: **provisional concept with partial simulated feasibility** — not ready
to claim fit, sealing or hot-use performance. Unranked: the reference cup and
stock lid were never measured, and no pass thresholds are frozen.

## 1. What the design is

A reusable three-part printed lid (no non-printed parts) for an unchanged
paper hot cup:

1. **Body** (printed upside-down, flat top on the bed, support-free): flat deck
   16 mm above the rim crown; a 1.2 mm conical **seal skirt** hanging inside the
   cup mouth (0.25 mm interference at z = −6.5 against the *assumed* wall);
   8 stop ribs seating on the bead crown; 12 **cantilever fingers** (8 × 1.2 mm,
   18.7 mm lever) whose hooks rest *outside* the largest assumed bead, so the
   fingers add no push-on force; an **arc spout** (≈103 mm², 4.4 × 23.5 mm) near
   the rim with a drain-back countersink; a **permanently open Ø1.2 mm vent** on a
   6 mm stand-pipe opposite the spout.
2. **Cam ring**: a 15° twist runs 12 lobes onto the fingers, pushing each hook
   ≈1.4 mm inward under the bead (positive lock, detent). Untwisting frees the
   lid.
3. **Shutter sector**: pivots on a split snap pin in the deck centre; detents at
   CLOSED (covers the spout, raised sealing ridge) and OPEN (+50°).

States: UNLOCKED → CARRY (locked, shutter closed, vent open) → DRINK (shutter
open) → AFTER-SIP. Assembly, BOM and Onshape guide: `exports/ASSEMBLY.md`.
Section/exploded views: `evidence/cad/section_views.png`,
`evidence/cad/top_views.png`, `evidence/cad/exploded_view.png`.

## 2. Problems addressed and how (requirement IDs → `requirements.csv`)

| Lid problem (research.md §1) | CL-1 response | Evidence status |
|---|---|---|
| Push-on force crushes the cup; lids pop off (R-ATT-01/03/04) | fingers add no push-on force; positive cam lock instead of friction snap | fingers: CAD clearance 0.1 mm at 91 mm rim; **seal skirt still needs ≈22–45 N (dry) / 8–17 N (wet) analytic** — the "zero insertion" goal is *not* met for the whole lid |
| Spill through the sip hole while carrying (R-LEAK-01/02/05) | shutter closes the spout in CARRY | the printed face seal is a **splash guard, not a seal**: 0.04 mL/s at a 20 µm gap, 0.6–0.8 mL/s at 50 µm (analytic) |
| Steam/pressure (R-PRES-01) | vent never closes | a sealed lid would reach +28/+52/+88 kPa when hot-filled at 60/75/90 °C (analytic upper bound): justifies the open vent |
| Vent leakage in tip-over (R-LEAK-05) | stand-pipe + small bore | analytic 0.49–0.71 mL/s with the vent lowest (60–90 °C, fill 0.5–0.95); 2D CFD showed ~0 over 1 s only because the shutter and rim were modelled as perfect walls (air lock) — **not evidence of tightness**; real leakage needs a second path (shutter gap or skirt gap), each ~0.5–0.85 mL/s analytic |
| Glugging / sudden jets (R-FLOW-02/03) | wide slot + separate vent | 2D CFD drink-45/60: decaying flow with no glug oscillation *within 1.5 s holds*, air entered via the vent — glugging remains an **open question** because **2D exaggerates the vent ≈25×**: in 3D the vent may throttle (≈0.1–0.6 kPa at 9–23 mL/s) |
| Dribble/puddles (R-DRIP-*) | countersink drains to the spout | not_run |
| Rim/seam leak (R-LEAK-06) | self-energising conical skirt | never simulated (rim idealised closed in CFD); depends on measured inner diameter |
| Cleanability (R-CLEAN-*) | 3 parts, tool-free disassembly, no hidden cavities other than finger/skirt gaps | design review only |
| End of life (R-MFG-10) | reusable single-polymer set | inconclusive |

## 3. Strongest evidence

**CAD/geometry** (`evidence/cad/cad_report.json`): all three parts are valid
single OCC solids; STLs watertight with consistent winding; zero interference
between body and ring (unlocked) and body and shutter (closed and open);
body ∩ assumed cup = 57.9 mm³, i.e. only the intended skirt-tip overlap.
Overall Ø103.8 × 18.4 mm above the rim. Parts fit the 180 mm build volume
(R-MFG-08 **pass**, the only binary pass claimed).

**Slicing** (Bambu Studio 02.05.00.66 CLI via `engineering/slice-a1-mini.ps1`,
official A1 mini 0.4 / 0.20 mm Standard / Textured PEI; `slicing/`): all parts
sliced support-free in PETG and PLA. PETG estimates: body 27.2 g / 1 h 07 m,
ring 16.2 g / 46 m, shutter 2.7 g / 8 m (≈46 g, ≈2 h per set). Toolpaths
(arc-aware parser) show the seal skirt as outer wall + gap-fill line on every
inspected layer (`evidence/slicing/toolpaths_body_zoom.png`). Nothing was printed.

**Structural (CalculiX 2.21, W3; `review/W3-report.md`, `evidence/fea/`)**:
v1.3 **failed** (root strain across layers 1.85 % vs 1.2 % screening limit;
hook engagement −0.24…0.77 mm). v2.0 on converged meshes (<0.5 % change):
root strain 0.80 % peak / 0.73 % rest (0.85 % at +0.2 mm thickness); cam force
1.18 N/finger (hand check 1.10 N); ring torque 0.48–0.61 N·m (μ 0.2–0.4
assumed); pull-off to the across-layer limit 10.7 N/finger at 22 °C (≈128 N
lid), 4.3 N (PETG 75 °C) and 3.3 N (PP 90 °C) per finger with *assumed*
temperature moduli. Hook engagement at the detent: **0.18 / 0.68 / 1.18 mm on
89 / 90 / 91 mm assumed rims → fail at the small end** (R-ATT-07); hook rise
0.34–0.38 mm vs a 0.5 mm gap.

**Fluid (OpenFOAM 14 incompressibleVoF, 2D planar, W2; `review/W2-report.md`,
`evidence/cfd/`)**: mass-balance error ≤ 0.009 % in every case; checkMesh OK;
drink-45 mesh change 1.0 → 0.7 mm: hold-mean spout flow +1.8 % (two levels
only, and the two levels used v1/v1.3 geometry). drink-45 (v1/v1.3 deck at
8 mm): first liquid at ≈31° tilt, hold mean 0.39 mL/s per mm depth.
drink-60 (v2.0): 0.89 mL/s per mm depth. carry-slosh-x (fill 0.95, 3 of 10 s,
v1.2) and tip-over (fill 0.8, 1 s hold, v2.0): vent escape ≈0. **drink-45 re-run on the exported v2.0 geometry (parent, h 1.0 mm, one mesh): hold mean 0.167 mL/s per mm depth — 57 % lower than on the 8 mm deck** — the taller v2.0 deck (needed for finger strain) delays spout wetting and reduces flow at 45° (R1 tilt table: spout first wetted at ≈39° at fill 0.8, ≈58.5° at fill 0.5). The only mesh pair (1.0/0.7 mm) compares different revisions, so mesh convergence is **not demonstrated** for v2.0.

**Analytic** (`scripts/analytic_screening.py` → `evidence/analytic/`): see
table in §2, plus deck outer surface ≈84 °C at 90 °C liquid (h_out 10), lip
contact temperature ≈51 °C (semi-infinite contact model), squeeze overpressure
0.5–1.9 kPa through the vent alone.

## 4. Failures, unknowns and what remains unverified

- **No measured cup or stock lid.** Every fit number is relative to an assumed
  fixture (assumptions.md A-CUP-*). Actual McCafé fit: **unverified**.
- **R-ATT-07 fail** on the assumed 89 mm rim; ±0.2 mm print stack drops the
  nominal rim to 0.32 mm engagement. Remedy needs the measured rim envelope.
- **Seal skirt insertion force** contradicts the zero-insertion intent; at
  0.25 mm interference the rim seal is lost on smaller cups. Proposed v3:
  crown seal preloaded by ramped hooks (decisions.md D-08) or a soft silicone
  O-ring (conditional BOM).
- **Shutter does not seal** under hydrostatic head (printed face contact).
- **Hot use:** PLA/PETG HDT ≤ 69 °C (0.45 MPa) vs ≈84 °C deck → R-HEAT-03 **fail**
  for those materials at 90 °C (judged against W1's *proposed* threshold, not a contract one);
  and R1 F1: fingers held 1.7 mm inward above HDT may take a permanent set that
  removes the 0.1 mm insertion clearance after one hot fill; PCTG/PP not established; creep not modelled.
- **CFD** is 2D, laminar, incompressible, isothermal, rim idealised closed,
  short holds, and mixed geometry revisions. It does not prove steam behaviour,
  3D vent throttling, glugging, slosh leakage over 10 s, or after-sip drips.
- **Not run:** carry-upright, slosh-y, tilt-hold, drink-30, after-sip,
  thermal-hold CFD; contact/paper-bead FEA; creep; wear; cleaning; food contact.
- Food-contact suitability of the printed article: **not established**.

## 5. Best argument against CL-1 and the next disproving test

Best argument: CL-1 adds two user actions and a larger, taller lid (Ø104 ×
18 mm), yet its two key promises are each undermined by an unproven interface —
the shutter is not a real seal under head, and the rim seal either crushes the
cup (high interference) or leaks on smaller cups (low interference). A stock
lid with a closable sip tab may do as well at lower cost.

Next test most likely to disprove it (physical-test-plan.md T1–T6, cool water):
measure ≥3 real cups' rim OD and inner diameter at 6.5 mm depth, print the PLA
fit set, and measure push-on force, lock engagement, pull-off force and 10 s
tip-over leakage (g) with the shutter closed. If push-on exceeds the stock
lid's or tip-over leakage is not clearly lower, the architecture fails its
purpose.

## 6. Separation of conclusions

| Question | Status |
|---|---|
| Simulated feasibility | partial: fingers v2.0 within strain screening limit; flows plausible in 2D |
| Physical fit on a McCafé cup | not_run (no measurement) |
| Printing success on the A1 mini | not_run (sliced only) |
| Hot-use performance | not_run; PLA/PETG expected to soften at 90 °C |
| Food-contact suitability | not_run / not established |

## 7. Contribution and borrowed principles

Borrowed (research.md §2): slider/rotary shutters, bayonet/cam-lock rings,
skirts on paper-cup rims, vent tubes. Contribution claimed (not a novelty
search): the combination of outward-resting cam-driven fingers that lock under
an unmodified paper bead, a permanently open stand-pipe vent with a closable
spout, and a single-orientation, support-free 3-part print layout — plus the
evidence chain showing where that combination still fails.
