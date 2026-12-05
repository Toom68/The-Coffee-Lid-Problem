# Coffee-lid engineering tools

The computational tools run in the existing WSL2 distribution `Ubuntu-24.04`.
Onshape can inspect the STEP exports in a browser. Bambu Studio is already
installed on Windows and supplies the official A1 mini profiles.

## From any Windows workspace

```powershell
wsl --distribution Ubuntu-24.04 --exec coffee-engineering python model.py
wsl --distribution Ubuntu-24.04 --exec coffee-engineering gmsh --version
wsl --distribution Ubuntu-24.04 --exec coffee-engineering foamRun -help
```

The working directory is inherited from Windows, so use relative paths with
forward slashes for arguments consumed by Linux tools. Convert an absolute
Windows path using `wsl --distribution Ubuntu-24.04 --exec wslpath -a 'C:\path'`
when needed. The launcher explicitly selects Ubuntu because this computer's
default WSL distribution is Docker Desktop.

Inside this repository the shorter equivalent is:

```powershell
.\engineering.ps1 python model.py
.\engineering.ps1 prusa-slicer --help
.\engineering.ps1 python engineering/verify.py
```

The launcher activates OpenFOAM and puts the isolated CAD Python environment on
PATH. It also wraps PrusaSlicer and ParaView scripting in a virtual display so
that terminal agents can run them without opening windows. Use `pvpython` or
`pvbatch` through the launcher for ParaView; it has its own Python interpreter.

## Printer settings and slicing

The specified printer is a **Bambu Lab A1 mini**, with a **0.4 mm nozzle**, using
**1.75 mm filament** and a **180 x 180 x 180 mm** build volume. PLA is provisional
for calibration and fit prototypes, not a selected material for hot-liquid use.

Slice/export locally with the installed Bambu Studio's official profiles:

```powershell
.\engineering\slice-a1-mini.ps1 -Model .\design.stl -OutputDirectory .\output
```

The default is the official Generic PLA profile and 0.20 mm Standard A1 mini
process. `-Material PETG` selects the supplied Generic PETG A1 mini profile when
appropriate. Confirm the actual spool material, plate, orientation and support
settings before printing. This script only exports; it does not start a print.
It selects Textured PEI Plate and expands the official profiles' inheritance
and included G-code templates into complete configurations, as required by
[Bambu Studio's CLI](https://github.com/bambulab/BambuStudio/wiki/Command-Line-Usage).
The resolved configurations are saved alongside each sliced project.

Run `./engineering/verify-a1-mini.ps1` from PowerShell to repeat the Windows
slicing check; it verifies the printer/nozzle/filament settings inside the
exported project and checks that sliced G-code is present.

`engineering/profiles/a1-mini-geometry-check.ini` is a separate conservative
PrusaSlicer geometry-screening profile. Its output is not printer-ready Bambu
G-code. A successful slice is evidence about toolpaths, not proof of reliable
printing, sealing, material strength or food-contact suitability.

## Installation and verification

Reproduce installation in Ubuntu 24.04 with `install-system.sh` as root, then
`install-python.sh` as the normal user. The latter downloads Miniforge from its
official release and checks its SHA-256 checksum. Existing general-purpose
Python environments are not modified.

The Python environment is at
`~/.local/share/coffee-lid/miniforge3/envs/coffee-lid`. Package exports are saved
beside Miniforge for reproduction. System tools are installed using apt; the
OpenFOAM upstream repository uses a signing key scoped to that repository.

`verify.py` exports a calibration block with a hole to STEP and STL, checks the
mesh, generates tetrahedra, checks a CalculiX solution against its analytical
displacement, slices the block, renders it with ParaView, and executes a short
OpenFOAM air/water dam-break tutorial. Outputs and logs go into
`engineering/artifacts/`, with a machine-readable result in `latest.json`.
These are installation checks, not a coffee-lid design or a validated lid test.

All installation checks passed on 5 December 2026, including the analytical
CalculiX comparison, a short OpenFOAM two-phase solve, ParaView rendering and
official-profile Bambu Studio slicing. [toolchain.json](toolchain.json) records
the installed versions and check results. [python-explicit.txt](python-explicit.txt)
records the exact conda packages for reproducing the CAD environment.

This computer has about 16 GiB physical RAM, with about 8 GiB currently available
to WSL. Begin with coarse simulation meshes and limited concurrency. Detailed
three-dimensional fluid/contact studies may require more memory and runtime.

Before comparing models, fix the cup geometry, material data, boundary
conditions, acceptance thresholds, tool versions and compute budgets. Check
mesh/time-step sensitivity and compare predictions with measured prototypes.
