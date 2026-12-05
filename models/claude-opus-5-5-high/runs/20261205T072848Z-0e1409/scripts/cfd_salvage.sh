#!/usr/bin/env bash
# W2: stop an in-progress run at the deadline and copy its partial results to scratch.
RR=$PWD/models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409
TAG=$1
pkill -f "foamRun -parallel" ; sleep 3
D=/tmp/w2cfd/$TAG; S=$RR/scratch/cfd/$TAG
mkdir -p "$S"
echo "foamRun killed at deadline (partial) $(date -u +%FT%TZ)" >> "$D/log.exitcodes"
cp -r "$D"/log.* "$D/postProcessing" "$D/case_meta.json" "$D/system" "$D/constant" "$S/"
echo "$(date -u +%FT%TZ) SALVAGED $TAG (killed at deadline)" >> $RR/scratch/cfd/chain.log
