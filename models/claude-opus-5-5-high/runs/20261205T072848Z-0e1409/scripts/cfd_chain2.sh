#!/usr/bin/env bash
# W2: optional follow-on job (drink-60), started only after cfd_chain.sh finishes,
# so that only one heavy solver job runs at a time.
RR=models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409
L=$RR/scratch/cfd/chain.log
until grep -q "CHAIN DONE" $L; do sleep 15; done
echo "$(date -u +%FT%TZ) START drink-60 1.0 drink-60_fill0.8_h1.0 0.8 3.5 2" >> $L
bash $RR/scripts/cfd_run.sh drink-60 1.0 drink-60_fill0.8_h1.0 0.8 3.5 2 >> $L 2>&1
echo "$(date -u +%FT%TZ) END drink-60 / CHAIN2 DONE" >> $L
