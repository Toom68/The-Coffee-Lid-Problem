#!/usr/bin/env bash
# W3b: after the v2.0 m3 band job, run the soft-material P=80 N pull-off decks.
RR="$(cd "$(dirname "$0")/.." && pwd)"
until grep -q '^v2.0_curved-band_PETG22_m3,' "$RR/evidence/fea/run_log.csv"; do sleep 5; done
bash "$RR/scripts/fea_run.sh" v2.0_curved-line_PETG75_m2_P80 v2.0_curved-line_PP90_m2_P80 v2.0_curved-line_PP60_m2_P80
