# Worker task — coffee lid run

Parent run ID: `20261205T064144Z-d5d31d`
Required parent model/provider/selector: `swe-2-1-max` on Devin CLI model service. You must not switch models or use a fallback. If you cannot verify that you are the same model, state the limitation in your report.
Identity evidence and permitted selector/inheritance route: parent runtime/config evidence is configuration_verified only; native `subagent_general` is permitted because official Devin documentation says it uses the same model as the parent. Backend attestation is not exposed.
CLI/agent and existing permission posture: Devin CLI 3000.11.92 inside Orca on Windows; use existing permissions only.
Deadline and compute/resource allowance: complete within 35 minutes; no heavy solver jobs and no nested delegation.
Execution location: local, same workspace.
Allocated active descendant slots and depth: no subdelegation; depth 1 worker.
Input transfer and output return method: current Git checkout plus your owned report files.
Base/design snapshot commit: `4ace30d77601dcfbb85e36bb32c23efe9b1cfbe6` (parent run checkpoint), based on `53cc8f921def2d11f21a67dc734871364ab4f7e0`.
Shared input SHA-256:
- contract `0f674079d311f9a6a0aeef5788bce85cf53aeb3d1d94e1256613f003d68c79f8`
- reference cup `a692fb376bbfda6dd6302fc3daceda002bad20315f05be8913ed6140a2d99918`
- toolchain `26d0293bdd27d836aaad166fac8adfb51ccfdb41c9393ef68375b3b465e8f33c`

## Shared context and prohibitions

The experiment reinvents the complete lid for an unchanged McCafé medium hot paper cup, target market Australia, for Bambu Lab A1 mini prototyping (0.4 mm nozzle, 1.75 mm filament, 180 x 180 x 180 mm build volume). The reference cup file has only null measurements, so all cup dimensions are provisional and actual McCafé fit is unverified. The contract is draft and has no absolute pass thresholds.

Read only: the pinned root `README.md`, `engineering/README.md`, `engineering/toolchain.json`, and files under `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/evidence/shared-inputs/` plus the parent run `requirements.csv` and `assumptions.md`. Ordinary public web research is allowed.

Do not read competitor designs, conversations, branches or other model folders. Do not modify shared benchmark rules, root/engineering files, another agent's files, `main`, or files outside your owned paths. Do not switch models, change accounts/permissions, send a print, purchase anything, connect to a printer, or create a PR. The parent retains integration ownership.

Report requirements:

- Outcome: completed, failed, inconclusive or blocked, with reason.
- Your model identity evidence and limits; do not claim backend attestation.
- Findings linked to requirement IDs R01-R22 and exact evidence paths.
- Sources/URLs/access dates for externally sourced claims.
- Commands/results if any, deviations, uncertainties and remaining work.
- Owned files changed. Do not commit; the parent will integrate and commit.


## Task name and objective

Fluid/thermal analysis preparation worker.

You own and may write only:
- `models/swe-2-1-max/runs/20261205T064144Z-d5d31d/cases/preparation/`

Perform no heavy solver jobs. Prepare lightweight first-order engineering models and case plans for later use:
1. orifice/slot drinking flow and air-replacement scaling;
2. hydrostatic head at tilt angles and what height a closed valve/seal must resist;
3. capillary pressure versus passage dimensions and contact-angle uncertainty;
4. steam/trapped-air pressure and heat-loss sanity calculations suitable as screening estimates;
5. what OpenFOAM 14 `incompressibleVoF` can and cannot establish for this problem, including units conversion, liquid outlet flux, mass balance, contact angle and acceleration/tilt setup;
6. structural/thermal inputs needed later for retention and creep, with uncertainties.

Create a reproducible Python script or module in your owned directory that computes these first-order quantities from explicit parameters, plus a short report `fluid-thermal-prep-report.md` in the same directory. Use the engineering launcher if you need Python, but keep runtime lightweight. Include commands, exit codes and output files. Do not simulate a guessed final lid or claim to test exported geometry.

Acceptance criteria: executable script exists, has documented inputs/outputs/units, runs successfully, writes a small CSV or JSON result, and the report links outputs to R01/R02/R05/R06/R08/R11/R12/R13/R16 and future CFD/structural case requirements.
