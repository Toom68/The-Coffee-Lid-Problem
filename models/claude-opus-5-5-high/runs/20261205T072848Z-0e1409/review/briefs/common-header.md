# Common worker brief header (parent run 20261205T072848Z-0e1409)

- Parent run ID: `20261205T072848Z-0e1409`; model slug `claude-opus-5-5-high`.
- Required model: **claude-opus-5-5-high** (Devin CLI catalogue "Claude Opus 5.5 High").
  Route: Devin CLI background `subagent_general`, whose documented behaviour
  (https://docs.devin.ai/cli/subagents, "subagent_general — The same model as the
  parent agent") inherits the parent model. Evidence level: configuration_verified
  only; backend build not exposed. Do NOT call any other AI service, image
  generator, coding assistant, `subagent_explore` or any model-switching route.
  Do not spawn further subagents (no slots allocated to you).
- CLI: Devin CLI 3000.11.92, local Windows host, Orca workspace
  `C:\Users\tomy\orca\workspaces\coffee-lid-problem\Opus-5.5-High` (shared with the
  parent; you are restricted to your owned paths below).
- Branch: `runs/claude-opus-5-5-high/20261205T072848Z-0e1409`. Do NOT commit,
  push, switch branches, stash, reset or touch git state — the parent commits.
- Base commit: `23b892df3de046a3ba042d1912af9c1de8555b1e`; parameter checkpoint
  commit `89e2d6152b2597ff65746322fa866b67482103da`.
- Shared input SHA-256: contract `f944bec841ec719e6eb39621c4942edc5de22bdc3d05b48185047fcaa2bcf4ef`,
  reference-cup `3ccfb64726466b937e69596d1a8a899c5b5f608fec7d61e0f51b2480e430f195`,
  toolchain `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c`.
- Run root (RR): `models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409`.

## Context

Assignment: reinvent the lid for an unchanged McCafé medium **hot** paper cup
(Australia assumed), printable on a Bambu Lab A1 mini (0.4 mm nozzle, 180 mm cube).
The real cup has **not been measured**: `benchmark/reference-cup.json` is all null.
The parent's cup fixture in `RR/design/params.py` is an explicit ASSUMPTION
(rim OD 90, bead 3.0 h × 2.8 radial, top ID 84.4, height 108, floor ID 56 mm).
Never describe those numbers as measured McCafé values.

Candidate CL-1 "Twist-Lock Slide Lid" (parameters in `RR/design/params.py`):
1. **Body**: inner plug + flexible flared seal lip (0.8 mm, 0.9 mm interference)
   wiping the cup's inner wall at z=-6.5; roof sits on the bead crown; outer skirt
   split into 16 cantilever fingers (1.4 mm thick, 9 mm free length) whose hook
   tips rest flared **outward** (1.6 mm) so the lid drops on with ~zero insertion
   force. Deck recessed (z≈4) behind a raised drinking rim (z=12) on +x; deck
   slopes 3° toward the spout so drips drain back through the spout.
   Spout = 24 × 5 mm slot centred at r=36 on +x. Vent = permanently open 1.2 mm
   hole at r=30 on -x atop a 6 mm stand-pipe below the deck (anti-slosh,
   permanent steam/pressure relief).
2. **Cam ring**: twisting ~9° drives 16 internal cam lobes onto the finger
   backs, pushing hooks 1.75 mm inward under the bead (locked), with a 0.15 mm
   detent. Unlock = twist back. Lock is two-handed, once per fill.
3. **Slider shutter**: thumb slider on the deck covering the spout in the carry
   state (pressing a 0.4 mm printed ridge), 8 mm travel to open. One-handed.
   Printed face seal → NOT assumed leak-tight; the vent is always open.

Operating states: UNLOCKED (fitting/removal), CARRY (locked, slider closed),
DRINK (locked, slider open), AFTER-SIP (return upright, slider open or closed).

Contract screening matrix (`benchmark/contract.json` test_protocol): temperatures
22/60/75/90 °C (assumptions, not McCafé data), fill 0.5/0.8/0.95, gravity
(0,0,-9.81), print error ±0.2 mm; cases carry-upright, carry-slosh-x/y
(a=1.5·min(t/0.5,1)·sin(2π·2t) m/s²), tilt-hold 45°, tip-over 90°, drink
(30/45/60°, 2 s ramp, 5 s hold), after-sip, thermal-hold 90 °C 30 min.
No absolute pass thresholds exist — report raw values; never invent a pass.
Convergence targets: last two refinements <5 % change; liquid mass balance
error <0.5 % of initial mass.

## Rules

- Read only: `benchmark/`, `engineering/`, `README.md`, and `RR/` files.
  Do not read `models/` folders other than RR, other branches, other
  workspaces under `C:\Users\tomy\orca\workspaces\coffee-lid-problem\` except this
  one, or any competitor material.
- Write only your owned paths (listed in your task). Do not edit shared files,
  `RR/design/params.py`, or other workers' paths.
- Linux tools: from the repository root in PowerShell or bash use
  `wsl --distribution Ubuntu-24.04 --exec coffee-engineering <cmd> <args>`
  (equivalent to `.\engineering.ps1 <cmd>`), relative forward-slash paths.
  Write substantial logic to script files; capture stdout/stderr and exit codes.
- Resource caps: ≤2 solver threads, ≤1.5 GiB RAM per solver job (the Windows
  host has only ~3 GiB free physical memory). Check `free -m` in WSL before a
  heavy run. Keep large outputs in `RR/scratch/` (git-ignored).
- No printing, purchasing, uploads, account or permission changes. Do not
  install software or modify the shared toolchain.
- Do not invent measurements, citations, material data, forces or test results.
  Label every value: measured / simulated / analytical / published / assumed.
  Use statuses pass / fail / inconclusive / not_run / not_applicable.
- Hard deadline: finish and return by the time stated in your task. If short of
  time, return partial work clearly labelled.

## Report (your final message, also saved to your report file)

Outcome (completed/failed/inconclusive/blocked + reason); model identity note
(route above, configuration_verified, no backend attestation); findings with
requirement IDs if known; exact evidence paths; commands + exit codes; numerical
results with units; mesh/time-step sensitivity; deviations; uncertainties;
remaining work; elapsed time; peak memory if measured; files you wrote.
