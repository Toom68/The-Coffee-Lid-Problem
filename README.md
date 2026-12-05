# The-Coffee-Lid-Problem

An experiment in whether AI models can reinvent the lid for a **McCafé medium
hot paper cup**, address its practical problems, and produce evidence that the
new design can work and be manufactured.

Each model should receive the same tools, starting information, test conditions
and compute allowance. Delegation and council reviews should use that run's
own model and version.

## The reusable prompt and repository layout

Give every model the same [master engineering prompt](benchmark/PROMPT.md).
It covers the design brief, constraints, installed tools, verification,
same-model delegation and council review, artifacts, branches and commits.
The [experiment protocol](benchmark/PROTOCOL.md) explains setup and integration.
Parallel same-model teams are encouraged, including a mixture of local and
Devin Cloud workers. The [hybrid execution guide](benchmark/HYBRID_EXECUTION.md)
covers model selection, remote tool setup, owned branches, artifact return and
cloud session lifecycle.

Each run develops on `runs/<model-slug>/<run-id>` and submits a draft PR.
After organiser review, its files are archived on `main` under
`models/<model-slug>/runs/<run-id>/`. Shared tools and benchmark rules stay in
their own directories. Repeat attempts preserve earlier runs.

The [shared contract](benchmark/contract.json) is currently provisional:
actual cup/rim measurements, the stock-lid reference and absolute acceptance
thresholds still need to be established for a ranked comparison. The prompt
allows useful exploratory work while requiring those uncertainties to remain
visible. See [the measurement plan](benchmark/MEASUREMENTS.md).

## Engineering environment

The toolchain uses the existing Windows/WSL2 Ubuntu 24.04 environment:

- CadQuery and Python for parameterised CAD, STEP/STL export and analysis.
- Gmsh and CalculiX for meshing and structural simulations.
- OpenFOAM 14 for fluid simulations.
- ParaView for scripted inspection and rendering.
- PrusaSlicer for offline geometry screening.
- The installed Bambu Studio for slicing with official A1 mini profiles.
- Onshape for browser-based inspection of STEP exports.

See [the setup and usage guide](engineering/README.md) for installation,
commands, verification and environment details.

The target printer is a **Bambu Lab A1 mini** with its standard **0.4 mm nozzle**,
**1.75 mm filament**, and **180 x 180 x 180 mm** build volume. Generic PLA is the
provisional calibration profile; material selection for hot-liquid tests is
still open.

## Running tools

From PowerShell in this repository:

```powershell
.\engineering.ps1 python model.py
.\engineering.ps1 python engineering/verify.py
.\engineering\verify-a1-mini.ps1
.\engineering\slice-a1-mini.ps1 -Model .\design.stl -OutputDirectory .\output
```

The slicing commands export files locally. Generated models, simulation
results and logs are excluded from Git by default.

## What verification establishes

The supplied checks use calibration geometry and a standard fluid tutorial,
not a proposed lid design. A successful simulation or slice is evidence for a
prototype, not proof of physical performance. A meaningful lid comparison also
needs measured cup dimensions, defined operating conditions, suitable material
data, numerical convergence checks and physical prototype tests.
