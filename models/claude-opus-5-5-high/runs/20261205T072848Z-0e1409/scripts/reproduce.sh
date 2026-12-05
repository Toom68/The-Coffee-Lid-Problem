#!/usr/bin/env bash
# Reproduce CL-1 (run 20261205T072848Z-0e1409) from committed inputs.
#
# From the repository root on Windows (PowerShell):
#   wsl --distribution Ubuntu-24.04 --exec coffee-engineering bash models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/reproduce.sh [quick|full]
#   .\models\claude-opus-5-5-high\runs\20261205T072848Z-0e1409\scripts\slice_all.ps1      # Windows Bambu Studio slicing
#   wsl --distribution Ubuntu-24.04 --exec coffee-engineering python models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/inspect_slices.py
#
# quick (default, ~3-5 min): CAD build + geometry checks + exports, analytic screening,
#                            slice inspection of existing projects, results compilation.
# full  (adds ~40-90 min, 2 threads, <1.5 GiB per job): re-runs the CalculiX finger
#                            study and the OpenFOAM 2D screening cases using the
#                            workers' committed scripts (see review/W2-report.md, W3-report.md).
# Any failing step stops the script (set -e) with that step's exit code.
set -euo pipefail
MODE="${1:-quick}"
RR="models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409"
step() { echo "== $(date -u +%H:%M:%S) $*"; }

step "CAD build + checks + STEP/STL export"
python "$RR/scripts/build_cad.py" > "$RR/scratch/build_cad.log"
python - "$RR/evidence/cad/cad_report.json" <<'EOF'
import json, sys
r = json.load(open(sys.argv[1]))
assert not r["hard_fail"], r["hard_fail"]
for k, v in r["interference_mm3"].items():
    if "expected 0" in k:
        assert v == 0.0, (k, v)
print("CAD checks OK, revision", r["revision"])
EOF

step "Analytic screening"
python "$RR/scripts/analytic_screening.py" > "$RR/evidence/analytic/analytic_stdout.log"

if [ -f "$RR/slicing/petg/cl1_body_print/cl1_body_print.a1-mini.3mf" ]; then
  step "Slice inspection (projects produced on Windows by slice_all.ps1)"
  python "$RR/scripts/inspect_slices.py" > "$RR/scratch/inspect_slices.log"
  python "$RR/scripts/plot_toolpaths.py" > "$RR/scratch/plot_toolpaths.log"
fi

if [ "$MODE" = "full" ]; then
  step "FEA (CalculiX) finger study"
  bash "$RR/scripts/fea_run.sh"
  step "CFD (OpenFOAM) screening cases"
  bash "$RR/scripts/cfd_run.sh"
fi

step "Compile results.csv"
python "$RR/scripts/compile_results.py"
step "done"
