#!/usr/bin/env bash
# W2: sequential chain of solver jobs (one heavy job at a time, 2 MPI ranks).
RR=models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409
L=$RR/scratch/cfd/chain.log
mkdir -p $RR/scratch/cfd
run() { echo "$(date -u +%FT%TZ) START $*" >> $L; bash $RR/scripts/cfd_run.sh "$@" >> $L 2>&1; echo "$(date -u +%FT%TZ) END $*" >> $L; }
run drink-45 1.0 drink-45_fill0.8_h1.0 0.8 3.5 2
run carry-slosh-x 1.0 carry-slosh-x_fill0.95_h1.0 0.95 3.0 2
run drink-45 0.7 drink-45_fill0.8_h0.7 0.8 3.5 2
run tip-over 1.0 tip-over_fill0.8_h1.0 0.8 1.5 2
echo "$(date -u +%FT%TZ) CHAIN DONE" >> $L
