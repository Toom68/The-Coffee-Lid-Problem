# Parallel local and Devin Cloud execution

Parallel work is encouraged. Use the same master prompt and model constraint
for a team split across the local machine and compatible Devin Cloud sessions.
The coordinator owns the task graph, global budget, integration branch and
final evidence. Cloud placement changes where tools run; it does not permit a
different engineering model or a separate experiment.
Here local/cloud identifies where workspaces and commands execute, not where
the model provider hosts inference.

## An effective initial team

Start two or three independent tracks when identity and resources permit:

| Track | Suitable placement | Initial work | Dependency before final testing |
| --- | --- | --- | --- |
| Requirements/materials/reference research | Local background subagent or cloud | Failure modes, sources, material evidence, measurement gaps | Agreed reference and requirements |
| CAD/printability or alternative concept | Local CAD tools, or a compatible cloud CAD environment | Parametric concepts, feature checks and prototype construction | Frozen geometry before official slicing |
| Fluid/thermal preparation and analysis | Cloud Linux environment or local WSL | Tool preflight, cases, boundary conditions and sanity checks | Exact candidate geometry and input hashes |

The coordinator can integrate evidence, resolve interfaces and prepare the next
decision while specialists work. Run truly independent cases or reviews
concurrently. Separate concept paths, worktrees and solver directories prevent
file races. Do not simulate a guessed future geometry while claiming to test
the eventual exported lid.

Default limits are **three active delegated workers in total**, including at
most **two cloud workers**, with at most **two heavy solver jobs** across the
run. All descendants share that allowance and the original 180-minute clock.
Cloud workers do not each get three more workers or another 180 minutes.
Subdelegation is allowed within coordinator-allocated slots and depth two where
the host supports it. Otherwise the coordinator can dispatch sibling tasks.

Resource checks are per host as well as per run. On the local machine, target
no more than 4 GiB combined solver memory and preserve actual headroom for WSL,
CAD and agent clients. Each remote host needs its own capacity check. If heavy
jobs need sequencing, keep useful lightweight specialists running. Other runs
on the same host consume resources too; their existence does not authorise
reading their design work or closing their sessions.

## Same-model local workers

Use the background general-profile route described in the master prompt and
[Devin's documentation](https://docs.devin.ai/cli/subagents). The alternative
supervised Orca/explicit-terminal routes need their own selector/readiness
checks. Keep briefs and file ownership explicit across all routes.

## Start compatible cloud workers

The installed CLI exposes `devin --cloud`, `devin cloud`, `devin ssh` and
`--prompt-file`. [Official cloud instructions](https://docs.devin.ai/cli/cloud)
describe selecting a repository, platform and model before the first message,
and resuming a session by ID or URL. A cloud session uses its own VM; it does
not automatically contain the local Windows or WSL environment.

An interactive preflight entry point is:

```powershell
devin --cloud
```

Use the documented `/repo`, `/platform` and `/model` controls to establish the
correct repository and the parent's exact model before engineering work.
Verify the selected cloud route and available account permissions. Do not
infer its model from a local CLI setting or from the service name.

For a verified non-interactive route, the [command reference](https://docs.devin.ai/cli/reference/commands)
and installed help provide the flag vocabulary. A possible command shape is:

```powershell
devin --cloud --model '<exact-parent-model-id>' -p --prompt-file '<complete-cloud-worker-brief.md>'
```

Use that shape only when the installed cloud route has been shown to honour
the selector. A flag being accepted is not proof. Include a preflight in the
brief: confirm repository/ref, model-selection evidence, environment and input
hashes before engineering work. If the cloud service cannot run the required
model, keep that task local or use another already-authorised compatible host.
Do not silently accept a default Devin model, mixed-model Fusion or an adaptive
route to gain cloud capacity.

Use the existing account and entitlements. Ordinary compatible cloud task
creation within the shared limits is already authorised by the master prompt;
do not ask the user repeatedly about routine placements. Honour genuine
authentication, access and provider-budget gates. Do not purchase credits,
upgrade plans, change organisation settings or create organisation secrets.
Record exposed usage/cost and limitations. Three created cloud sessions is the
current per-run cap; lost launch receipts require reconciliation, not another
possibly duplicated billable session.

## Keep context and tasks separate

Prefer a focused worker brief to transferring the coordinator's entire
conversation. Supply the repository URL, exact base and design commits, parent
run ID, model/permission constraint, shared-input hashes, permitted read/write
paths, dependencies, output contract, worker branch, allocated slots, deadline,
reproduction requirements and return channel. Do not send unrelated local
files, environment dumps, browser profiles or credentials.

The documented [handoff workflow](https://docs.devin.ai/cli/handoff) can transfer
context, the current branch and uncommitted work, and can support cloud work
while local work continues. Use it deliberately for a scoped task. Do not
automatically pick up a cloud branch into the active coordinator checkout:
preserve ongoing work and integrate the worker's exact commit safely.

An Orca paired server is a separate execution mechanism from Devin Cloud.
`worker-start --on <server>` takes a configured Orca server selector and its
repository, not a Devin Cloud session URL. Follow the installed remote-placement
reference. A local Orca terminal can host a cloud CLI client only when that
launch/readiness route is verified. Otherwise use the service's supported
session lifecycle and record its session ID/URL and completion evidence. Do not
invent an Orca cloud adapter or unsupported `devin cloud start/stop` commands.

## Prepare and verify the remote tools

Cloud work must check its actual OS, CPU, memory, repository/ref and tools.
On an Ubuntu 24.04 session, the committed `engineering/install-system.sh` and
`engineering/install-python.sh` can provision the engineering environment,
using the session's supported privileges. `engineering/python-explicit.txt`
records the local CAD environment's exact Linux packages. Use it where
compatible and verify the resulting environment. Run Linux tools directly
through that host's `coffee-engineering` entry point, not Windows `.ps1` or
`wsl.exe` commands.

Other cloud images may need an available compatible container/environment.
Never claim identical tools without checking versions and relevant calibration.
Record any justified difference and its effect on comparison eligibility. If
setup is unavailable or too expensive for the remaining budget, use that worker
for suitable research/preparation and return the numerical task to a compatible
host. Setup and downloads count towards elapsed/resource usage. Do not change
the shared local installations to make a remote environment appear identical.

The Windows Bambu Studio installation, official local profiles and physical
printer remain local resources. Return the final geometry for local A1 mini
slicing and inspection with the shared helper. A cloud geometry/slicer result
does not claim that local verification happened. A cloud-led run can request a
bounded same-model local verification task and integrate its evidence.

## Return artifacts through explicit interfaces

Assign each worker a `workers/<model-slug>/<run-id>/<task>` branch or an
equivalent verified isolated branch. It may push only the assigned task's
owned files under the run directory when the coordinator authorises it. The
coordinator checks path scope, source/input hashes, diff and results before
cherry-picking the returned SHA onto the run branch. A worker must not merge to
`main` or create the run's final submission PR. If a service requires a worker
PR, target the coordinator's run branch and label its purpose clearly.

For large fields/meshes outside Git, use an explicit authorised transfer and
artifact manifest. The [SSH documentation](https://docs.devin.ai/cli/ssh)
describes `devin ssh <session-id-or-url>` and file-transfer access. Use current
documented syntax and check transferred hashes, sizes and ownership. Do not
copy credentials or push oversized raw time directories to work around Git
limits. Return compact evidence and regeneration scripts even when large data
stay in scratch storage.

Record actual host and cloud session IDs/URLs, selected/resolved model evidence,
task ownership, dispatch/return times, commits, tool versions, resources,
transfers and overlap in `run.json` and the task timeline. Provider data that
are unavailable stay unknown. Report useful concurrency actually achieved,
not merely workers planned or terminals opened.

## Settle the sessions you created

Devin Cloud sessions can persist after a CLI client exits; the [cloud
guide](https://docs.devin.ai/cli/cloud) documents that behaviour. A completed
print-mode command, terminal closure, disconnection or archive is not by itself
proof that remote execution and billing have stopped. Use supported session
controls to establish the completed/stopped state of your own tasks, preserve
artifacts, and record the lifecycle result. Do not close unrelated sessions.
If control is unavailable or ambiguous, give the operator the exact session
IDs/URLs and unresolved status. Do not launch replacements on silence.

This guide was checked against official documentation and installed CLI help.
It does not claim that a cloud session was launched or that every parent model
is available in the user's cloud account. Establish those capabilities during
each run's preflight and keep local parallel work useful if a cloud route is
unavailable.
