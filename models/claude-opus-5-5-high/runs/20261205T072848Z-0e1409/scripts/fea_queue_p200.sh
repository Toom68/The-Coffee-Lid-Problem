#!/usr/bin/env bash
# W3: wait until the flat-line m3 job has finished, then run the P=200 N decks.
RR="$(cd "$(dirname "$0")/.." && pwd)"
until grep -q '^flat-line_PETG22_m3,' "$RR/evidence/fea/run_log.csv"; do sleep 5; done
bash "$RR/scripts/fea_run.sh" curved-line_PETG22_m1_P200 curved-line_PETG22_m2_P200
