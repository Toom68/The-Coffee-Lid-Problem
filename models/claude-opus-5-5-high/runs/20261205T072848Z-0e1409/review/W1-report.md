# W1 report — requirements, prior art, materials, physical test plan

**Outcome: completed** (research/desk work only; no solver jobs, no physical
tests, no printing). Partial limits are listed under Uncertainties.

**Model identity:** Devin CLI background `subagent_general` launched by the
parent; documented behaviour "the same model as the parent agent"
(https://docs.devin.ai/cli/subagents) → required model claude-opus-5-5-high.
Evidence level **configuration_verified** only; no backend build exposed, no
backend attestation. No other AI service or subagent used.

**Run:** parent run `20261205T072848Z-0e1409`; RR =
`models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409`. No git operations
performed. Only `benchmark/`, `README.md` and RR files were read locally.

## Files written (owned paths only)

| Path | SHA-256 (at write) |
|---|---|
| `RR/research.md` | 248f1b44a7bf493b800569f8f445aa8836b05848ded826067aa387b50078b898 |
| `RR/requirements.csv` | 12c7b3a6e1ab4b3e3da32ebce669f1b5878d39b26fe1bfc6795c0fd0183b353e |
| `RR/physical-test-plan.md` | 4cab1e005b1a6519c66c7cc3bd95df37fbb9725b642bddf6d64d369cfed27315 |
| `RR/review/W1-report.md` | this file |

## Key findings

1. **McCafé AU lid (published, partial):** McDonald's AU states wood-fibre hot
   lids in WA (Feb 2024) and SA (Aug 2024). No public statement found for other
   states; no dimensions/mass/geometry anywhere → AU baseline lid **unknown**,
   may vary by state (research.md §1.1). UK moulded-fibre hot lids (Jan 2025)
   were withdrawn in England late Nov 2025 after reports of lids falling off,
   leaking and going soggy (UK, not AU evidence; research.md P5).
2. **Lid problems with sources (research.md §1, P1–P16):** slosh while walking
   (Mayer & Krechetnikov 2012), unsealed sip/vent holes (US 8,851,325),
   seam-wicking drips at the rim (NCUR 2017), pop-off/rim variation (US
   6,056,144, WO2008104019), scald severity and serving temperatures (Liebeck;
   Brown & Diller 2008: served 71–85 °C, preferred 60 ± 8.3 °C; Australian
   paediatric series 2004), burnt-tongue/aroma/nose (Viora, Solo Traveler),
   drain-back recesses (US 4,589,569), teapot-effect dribble (Duez 2010),
   glugging (Clanet & Searby; Fluids 2023), steam (KeepCup: keep plug open
   > 65 °C), squeeze jets (Stojo; US 8,550,269), foam (US 2012/0152968),
   condensation (US 6,578,726, no quantitative data found), AU end-of-life (PS
   #6 lids not kerbside-recyclable; WA ban enforced 1 Mar 2024 exempts reusable
   lids; SA ban 1 Sep 2024).
3. **Prior art vs CL-1 (research.md §2):** slider shutters (US 6,752,287;
   9,238,529; 11,021,304; 12,179,966), slotted flexible skirts on paper-cup
   beads (US 10,856,681), rotate-to-lock under bead (US 6,056,144), lock/cam
   rings (US 2012/0223077) are all prior art. Apparently new combination (no
   formal search): outward-flared resting fingers clamped inward under an
   unmodified paper-cup bead by an external cam ring, plus a vent stand-pipe.
   No FTO opinion.
4. **Materials (research.md §3, published TDS values):** PLA Basic Tg 60,
   HDT 57/54 °C; PETG HF Tg 66, HDT 69/62 °C, E 1810 (XY) / 1540 (Z) MPa
   (secondary transcription); Prusament PETG HDT 68/68, E 1.5 GPa; PCTG
   Tg 80–85, HDT 71/61 (COEX) or 76/64 (Spectrum), 74/64 (3D-Fuel); ASA HDT
   100/92 but **Not Recommended** on A1 mini; CoPA nylon HDT 111/70 but needs
   enclosure (Not Recommended); PP grades vary (HDT 54/41 BASF vs 90 @0.455
   Braskem), need PP-specific bed adhesion; TPU 95A HF HDT/Vicat N/A.
   **No A1-mini-suitable rigid material has HDT ≥ 90 °C**; modulus/creep at
   60–90 °C is unpublished → unknown. Bambu PETG wiki says "PETG filaments are
   NOT food-contact grade" while Bambu's EU 10/2011 page lists PETG
   Translucent as tested — conflicting manufacturer statements.
   Recommendations: (a) fit prototype PLA Basic (cool only; forces ~1.4×
   PETG by modulus ratio, analytical); (b) hot-functional candidate PCTG, PETG
   HF fallback — **both conditional**; (c) mandatory tests: lid temperatures,
   deformation/relaxation after 30 min at 90 °C, retention after heat, wash
   cycles, residue, no mouth contact. Silicone VMQ O-ring (85 × 3 mm, FDA/EC
   1935 vendor-declared) is a **conditional BOM** option; size selectable only
   after the cup ID at the seal plane is measured.
5. **Conflicts** (research.md §4): carry seal vs steam vent; wide spout vs
   slosh/jet; zero insertion force vs retention (two-handed lock, forgotten-lock
   misuse); preloaded lip vs hot creep and wet paper; reusable vs cleanable
   crevices; material heat resistance vs A1 mini printability; end-of-life.
6. **requirements.csv:** 53 rows (R-LEAK 8, R-DRIP 4, R-FLOW 8, R-PRES 3,
   R-HEAT 5, R-ATT 9, R-CLEAN 6, R-MFG 10), all `status = not_run`, every
   threshold prefixed "PROPOSED" (contract has none). Slightly above the
   ~30–45 target to cover every §5 bullet; parent may merge rows.
7. **physical-test-plan.md:** tests T1–T16 with equipment, ≥ 3 cups / ≥ 3 stock
   lids / ≥ 3 CL-1 sets per material, n ≥ 3 repeats, cool-water first; hot
   tests T12–T14 and dishwasher cycles marked operator-only; hot tip-over and
   drinking by mouth excluded. Slosh rig amplitude ±9.5 mm at 2 Hz derived
   analytically from the contract waveform (a = 1.5 m/s²).

## Commands and exit codes

- `date -u` (several) — exit 0.
- `cat`/`ls` of brief, params, contract, reference-cup, MEASUREMENTS, PROMPT.md §5 — exit 0.
- `wsl --distribution Ubuntu-24.04 --exec coffee-engineering python -c "<csv check>"`
  → 53 rows, all 9 columns, unique IDs, statuses {not_run} — exit 0.
- `sha256sum` of written files — exit 0.
- web_search / webfetch: ~35 queries; fetch failures: McDonald's AU packaging
  page and Bambu food-contact page (HTTP 403), Bambu A1 mini FAQ (empty),
  Bambu PETG HF TDS PDF (binary, unreadable) — content taken from search
  snippets / mirrors / secondary transcriptions, labelled as such.

## Numerical results

None measured or simulated. All numbers are published source values or one
analytical conversion (slosh amplitude 9.5 mm; PLA/PETG modulus ratio ≈ 1.43).
Mesh/time-step sensitivity: not applicable.

## Deviations

- requirements.csv has 53 rows instead of ~30–45.
- Some datasheet values come from secondary transcriptions (FilamentDB,
  FilamentCat) or mirror PDFs because the primary file could not be read.
- No Bambu PCTG datasheet located; PCTG values are from COEX/Spectrum/3D-Fuel.

## Uncertainties / remaining work (for parent)

- Confirm McCafé lid material in the sample's state; measure everything in
  reference-cup.json.
- Formal patent/FTO search not done; vent stand-pipe prior art "not found" only.
- Food-contact test conditions behind Bambu's EU 10/2011 listing not retrieved.
- O-ring availability in Australia not checked.
- PCTG printability on A1 mini (profile, bed 80 °C limit) unverified.
- The parent should map requirement IDs into results.csv/report.md and update
  statuses only from actual evidence.

Elapsed: ~10 min (07:34:59Z → ~07:45Z, 2026-12-05). Peak memory: not measured
(no solver jobs).
