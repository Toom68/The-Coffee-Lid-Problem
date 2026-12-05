# Running the coffee-lid experiment

The same [master prompt](PROMPT.md) is used for every model. Its assignment is a
complete redesign of the lid for an unchanged **McCafé medium hot paper cup**.
The shared [contract](contract.json) defines the experiment and the
[reference file](reference-cup.json) records actual cup/baseline evidence.

## Branches and folders have different jobs

Branches isolate development. Folders preserve each model's result after it
has been merged. The permanent layout on `main` is:

```text
README.md
engineering/                    shared installed-tool documentation and helpers
benchmark/                      the identical prompt, rules, inputs and templates
models/
  README.md
  <model-a>/runs/<run-id>/       that model's complete submission
  <model-b>/runs/<run-id>/       another model's complete submission
  <model-a>/runs/<later-id>/     a repeat attempt, without replacing the first
```

Use `runs/<model-slug>/<run-id>` for participant development and
`workers/<model-slug>/<run-id>/<task>` when a worker needs a named branch.
Orca's returned branch name is authoritative; never rename an unrelated branch
to fit a naming convention. Shared changes use `setup/<topic>` or
`benchmark/<topic>`, with their own PR. Participants do not edit shared files or
other model folders. The organiser manages the shared inputs and integration.

Do not create a separate GitHub repository for each model or replace `main`
with the latest model's whole checkout. Merge one model's run directory at a
time. An archived failure is useful evidence and should retain its history.

## Freeze a cohort before comparing it

A cohort is a group of runs intended for direct comparison. Before a ranked
cohort starts, the organiser should:

1. Confirm the market and packaging revision of the McCafé medium hot cup.
   Measure the cup/rim and characterise the lid supplied with it, following
   [MEASUREMENTS.md](MEASUREMENTS.md). Commit common reference assets and sources.
2. Freeze the acceptance metrics, absolute thresholds, baseline, tolerance
   envelope, material assumptions, use cases, resource limits and permitted
   assistance in `contract.json`. Explain any changes from its draft defaults.
3. Verify the shared toolchain and record the exact shared-input hashes. A
   script being installed is distinct from its solver or profile being usable.
4. Commit/merge the shared setup, resolve one exact starting SHA and give it to
   every participant as `BENCHMARK_BASE_COMMIT`. Keep that ref available.
5. Record the cohort ID and starting SHA in an operator-controlled experiment
   record, for example a GitHub tracking issue. The final commit cannot contain
   its own SHA; avoid trying to solve that with endless metadata commits.

**The current contract is deliberately provisional.** No actual cup dimensions,
stock-lid geometry or absolute pass thresholds have been supplied. The tools
are installed and calibrated, but that does not make the physical reference
known. The master prompt is usable now for exploratory design; such runs must
disclose assumptions and cannot claim verified fit or a ranked win. The
organiser can later lock the measured reference and start a new cohort.

Default run limits are proposed common limits, not observed model usage: 180
minutes elapsed, three active delegated workers across local/cloud locations,
up to two compatible Devin Cloud workers, two heavy solver jobs across the run,
and two threads per solver. Keep local solver memory within a combined 4 GiB
target and actual available headroom; remote hosts need their own checks.
Useful simultaneous delegation is explicitly encouraged. Council time is included
in the total. Set suitable common limits before a cohort starts. Record actual
CPU/memory/elapsed usage and token/cost usage where available; unknown does not
mean free. Never treat a prompt's cooperative limit as an enforced sandbox.

Do not change the rules to help a struggling candidate midway through a
comparison. If reference data or a shared tool are repaired, preserve the old
run, document the change and identify which runs need repetition. Do not turn
an incomplete or mixed-protocol group into a numerical leaderboard.

## Start each model in a clean Orca workspace

Choose the model in the CLI or host. The prompt itself does not contain a
provider-specific model name. Give every participant the same permitted
local/cloud resource policy, tool versions, account constraints and permissions
policy where possible. Record actual execution locations and hardware; remote
compute is not automatically equivalent to the local host.

Resolve the Orca CLI with the installed `orca-cli` skill. A setup operator can
create a clean independent workspace from the shared ref without launching a
model accidentally:

```text
<resolved-orca> worktree create --name <unique-run-workspace> --no-parent --base-branch <pinned-starting-SHA> --json
```

Read the returned path/branch rather than guessing them. Start the selected
model in that checkout. In the actual launch terminal, a Devin CLI example is:

```powershell
$env:BENCHMARK_BASE_COMMIT = '<the-common-full-commit-SHA>'
devin --model '<the-selected-exact-model-ID>' --permission-mode accept-edits --prompt-file '.\benchmark\PROMPT.md'
```

Replace the model selector at launch, not inside the prompt. Use `devin models`
and installed help for currently available IDs. Do not pass unresolved
placeholders. Alternatively, select the model in the existing Orca/Devin UI
and give it the complete master prompt with the pinned SHA as launch context.
An environment variable in one terminal is not guaranteed to reach a separate
Orca-created terminal: set or supply the context where the agent really starts.

The example permission posture is not an instruction to change a user's
established posture. Check host requirements. Devin's installed help describes
`smart` approval mode as involving a separate fast model; avoid deliberately
choosing that for a strict single-engineering-model comparison. Mandatory host
safety mechanisms are not engineering collaborators and may be opaque.

The participant derives its own model/run folder and branch from actual
runtime identity. A run whose backend identity cannot be established should
report that limitation rather than claim verified same-model delegation.

## Delegate without changing the experiment

The master prompt encourages simultaneous same-model workers, including a
mixed local/Devin Cloud team. Start independent tracks early and overlap useful
work; use dependencies and owned paths to determine what must wait. Nested
delegation is allowed within coordinator-allocated slots and depth two, with
every descendant counting against the same global allowance. A runtime that
cannot nest can use coordinator-dispatched siblings instead.

Prefer Devin's documented background `subagent_general` profile for local
same-model work. Check the [hybrid execution guide](HYBRID_EXECUTION.md) for
cloud launch, environment preparation, artifact return and session cleanup.
Do not choose router-selected exploration profiles or mixed-model Fusion for
this single-model experiment. The runtime's actual model selection support must be checked:
Devin's own `--model` option and the council's argv launch lane are distinct
from `orca orchestration worker-start --model`. The installed Orca help does
not promise that worker selector for Devin. A passed flag is not proof of a
matching worker model. Use a verified route or work alone.

Workers get their own self-contained brief, input snapshot, budgets, owned
paths and evidence requirements. File ownership is explicit. Separate editing
worktrees and inspection of returned commits prevent competing writes, while
runtime messages and completion receipts maintain task accountability.

The optional council is two seats, one round, concurrency two when resources fit, all on the
parent model, with all staff explicitly configured. The parent may supervise
manually. A memory preflight must consider idle retained sessions as well as
active reviewers, and active council agents share the run's global worker
allowance. Reduce concurrency only for a concrete resource/capability limit
and record the reason. The parent is pre-authorised to map the two specified review
duties to the proposed perspectives and approve the exact matching roster.
The actual council approval/hash mechanism remains required. If the installed
skill/runtime requires an additional real human gate, honour it and disclose
the exact source of that requirement; continue independent work where possible.

Council launchers and model selectors change over time. The prompt therefore
requires installed skills/catalogs and receipts instead of a hard-coded
provider choice or guessed configuration. No council or worker was launched
merely to write this protocol.

## Submit and integrate on GitHub

Each participant creates coherent local checkpoints, pushes only its run
branch, and opens one draft PR against `main`. The PR body points to its own
run README, requirements, report, raw results, artifact hashes, reproduction
command and limitations. Its diff should contain exactly one run directory.
Small STEP/STL exports, sliced projects and curated evidence belong with the
source; large raw time directories/caches go into ignored scratch storage.
The contract supplies project file-size limits. Do not commit private session
exports, authentication files or unrelated work.

The organiser should inspect a submission before integration:

```powershell
gh pr view <number> --repo Toom68/The-Coffee-Lid-Problem
gh pr diff <number> --repo Toom68/The-Coffee-Lid-Problem --name-only
gh pr diff <number> --repo Toom68/The-Coffee-Lid-Problem
```

Check ownership, completeness, model/assistance evidence, baseline/input
hashes, reproduction, raw-result traceability, operating states, failures and
the distinction between simulation and physical proof. This review decides
whether the run is honestly archivable; it is not permission to invent a pass.
When ready, the organiser can mark it ready and merge while retaining history:

```powershell
gh pr ready <number> --repo Toom68/The-Coffee-Lid-Problem
gh pr merge <number> --repo Toom68/The-Coffee-Lid-Problem --merge
```

These are organiser commands, not participant permissions. Do not enable
auto-merge or delete audit branches automatically. If `main` is checked out
elsewhere, do not move that workspace or force its branch. Participants can
leave their branch based on the frozen ref; the organiser resolves any true
merge conflict while preserving the submitted evidence and original head SHA.

For maximum independence, freeze all participants' final submission commits
before integrating their results or asking models for cross-model comparison.
The evaluator may then inspect all submissions and publish a separate
comparison keyed to the exact submitted commits. Organisational rules cannot
prove that an agent with broad filesystem access never read a peer's work;
record the evidence and limits of that control honestly.

## What a comparison may conclude

Judge problem coverage, real use, geometry/fit, quantified performance,
manufacturing, material/thermal justification, reproducibility, uncertainty,
resource use and honesty. Do not reward claim count, attractive renders,
agent count or consensus as substitutes for evidence. Do not penalise an honest
`not_run` as if it were a fabricated passing result.

Physical-fit, actual print, hot-use and finished-article suitability require
their own evidence. A successful numerical installation test does not certify
any candidate. A result can be a strong provisional concept while remaining
unverified for real hot coffee. Preserve that distinction on `main`.
