# Submission: claude-opus-5-5-high / 20261205T072848Z-0e1409

> **Organiser note: this diff is wider than one run directory.** The branch starts from `origin/setup/benchmark-protocol` (`23b892d`) because `main` has no `benchmark/` directory (decisions.md D-01). Compared with `main`, it therefore also shows the organiser's two setup commits (`c26250b`, `23b892d`: `benchmark/`, `.github/`, `.gitignore`, `README.md`, `models/README.md`). This run changed none of those files. Its own changes are limited to `models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/`. Merge the setup branch first, or retarget this PR to it.

**Verdict: provisional concept, partly feasible in simulation. Unranked.** The McCafé cup and its stock lid were not measured. Nothing was printed or physically tested.

## Design: CL-1 v2.0 "Twist-Lock Shutter Lid"

Three printed parts; no supports and no non-printed parts.

- **Body.** Printed upside-down. It has:
  - a flat deck 16 mm above the rim;
  - a 1.2 mm conical seal skirt with 0.25 mm interference against the assumed cup;
  - 12 cantilever fingers that rest outside the bead;
  - an arc spout of 103 mm²;
  - a permanently open Ø1.2 mm stand-pipe vent.
- **Cam ring.** A 15° twist locks the hooks under the bead.
- **Rotary sector shutter.** Covers the spout for carrying.

Operating states: UNLOCKED, CARRY, DRINK and AFTER-SIP. See `exports/ASSEMBLY.md`.

## Identity and baseline

- **Model:** `claude-opus-5-5-high`, Devin CLI 3000.11.92. The evidence is `configuration_verified` (config file plus the session context); the backend is not attested.
  - Workers W1, W2, W3/W3b and R1 were local background `subagent_general` sessions, which by documentation inherit the parent's model.
  - No cloud workers and no council were used.
- **Base commit:** `23b892df3de046a3ba042d1912af9c1de8555b1e` (origin/setup/benchmark-protocol). origin/main has no `benchmark/` directory; see decisions.md D-01.
- **Shared input hashes (SHA-256):**
  - contract: `f944bec841ec719e6eb39621c4942edc5de22bdc3d05b48185047fcaa2bcf4ef`
  - reference-cup: `3ccfb64726466b937e69596d1a8a899c5b5f608fec7d61e0f51b2480e430f195`
  - toolchain: `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c`
  - prompt: `c8a34aa6e15644c4118c27075521025b5f73d96a82f7d43ed40f65e8d2984342`
- **Design checkpoint:** `742b0abf221d34e8614efa18fa933f110bf631f7` (params v2.0, sha256 `88d32ca65369152451acf9df75121bb85469205c73fd174ef6e421eac50e8217`).

## Evidence

All evidence is in `models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/`.

| Area | Status | Key result |
|---|---|---|
| CAD | pass | Valid single solids and watertight STLs. No unintended interference. Ø103.8 × 18.4 mm. |
| Slicing (Bambu 02.05.00.66, official A1 mini profiles) | sliced | Support-free in PETG and PLA. About 46 g and about 2 h per set in PETG. |
| FEA (CalculiX) | v1.3 **failed**; v2.0 inconclusive | v2.0 root strain is 0.80 % against a 1.2 % across-layer screening limit. Hook engagement is **0.18** / 0.68 / 1.18 mm on assumed 89 / 90 / 91 mm rims, which fails at 89 mm. |
| CFD (OpenFOAM 14, 2D VoF) | inconclusive | Mass balance error ≤ 0.009 %. Drink-45 flow on v2.0 is 57 % lower than on the 8 mm deck. Cases mixed design revisions and holds were short. |
| Analytic | inconclusive | A sealed lid would reach +28 to +88 kPa, which is why the vent is always open. The shutter is a splash guard, not a seal. Skirt push-on force is about 8–45 N. |
| Review R1 (same model, one reviewer) | 2 critical, 7 major | Hot set of the fingers, marginal hook engagement, hook overhang, snap pin, drinking onset angle. All findings are recorded as open. |

## Reproduce

```powershell
wsl --distribution Ubuntu-24.04 --exec coffee-engineering bash models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/reproduce.sh quick   # full = + CFD/FEA
.\models\claude-opus-5-5-high\runs\20261205T072848Z-0e1409\scripts\slice_all.ps1
```

## Material limitations

- The cup fixture's dimensions are assumptions; fit on a real McCafé cup is unverified.
- There is no stock-lid baseline.
- PLA and PETG are expected to soften at 90 °C. PCTG and PP are unproven.
- Food-contact suitability is not established.
- CFD is 2D only and covers few cases.
- The rim seal depends on the cup's inner diameter.
- The design needs two user actions and is larger than a stock lid.

## Physical tests still needed

See `physical-test-plan.md`. In order:

1. Measure ≥3 cups (rim OD, bead underside, inner diameter at 6.5 mm).
2. Coupon tests:
   - C1: hot set of a finger;
   - C2: hook-overhang droop;
   - C3: snap-pin cycling.
3. Cool-water tests of a PLA fit set: push-on force, lock engagement, pull-off, and tip-over leakage weighed with each leak path taped in turn.
4. Hot tests, only under the operator's control.
