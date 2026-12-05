#!/usr/bin/env bash
# W2: build + mesh + run one CL-1 2D VoF case.
# Usage (repo root): coffee-engineering bash RR/scripts/cfd_run.sh <case_id> <h_mm> <tag> <fill> <end_s> [np]
# The solver runs in a Linux-native work dir (/tmp/w2cfd/<tag>) because per-time-step
# function-object output to the /mnt/c (9p) filesystem is slow; results (logs,
# postProcessing, last time dir) are copied back to RR/scratch/cfd/<tag>.
set -u
RR=$PWD/models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409
CASE=$1; H=$2; TAG=$3; FILL=$4; END=$5; NP=${6:-2}
D=/tmp/w2cfd/$TAG
S=$RR/scratch/cfd/$TAG
rm -rf "$D" "$S"; mkdir -p "$D" "$S"
python $RR/scripts/cfd_build_case.py "$CASE" "$H" "$D" --fill "$FILL" --end "$END" > "$D/log.build" 2>&1 || { echo "build failed"; cp "$D/log.build" "$S/"; exit 2; }
C=$RR/cases/cfd/$TAG; rm -rf "$C"; mkdir -p "$C"; cp -r "$D/system" "$D/constant" "$D/0" "$D/case_meta.json" "$C/"
cd "$D"
blockMesh > log.blockMesh 2>&1; echo "blockMesh exit $?" | tee -a log.exitcodes
createZones > log.createZones 2>&1; echo "createZones exit $?" | tee -a log.exitcodes
checkMesh > log.checkMesh 2>&1; echo "checkMesh exit $?" | tee -a log.exitcodes
date -u +%FT%TZ > log.start
T0=$(date +%s)
if [ "$NP" -gt 1 ]; then
  decomposePar > log.decomposePar 2>&1; echo "decomposePar exit $?" | tee -a log.exitcodes
  /usr/bin/time -v mpirun --oversubscribe -np "$NP" foamRun -parallel > log.foamRun 2> log.time
  RC=$?
else
  /usr/bin/time -v foamRun > log.foamRun 2> log.time
  RC=$?
fi
T1=$(date +%s)
date -u +%FT%TZ > log.end
echo "foamRun exit $RC wall_s $((T1-T0))" | tee -a log.exitcodes
grep -E "Maximum resident" log.time | tee -a log.exitcodes
cp -r log.* postProcessing case_meta.json system constant "$S/" 2>/dev/null
