#!/usr/bin/env bash
# W3: run CalculiX for every deck listed in scratch/fea/decks/jobs.txt (or the
# jobs given as arguments), one job at a time, 2 threads.
# Usage (from repo root):
#   wsl --distribution Ubuntu-24.04 --exec coffee-engineering bash \
#       models/claude-opus-5-5-high/runs/20261205T072848Z-0e1409/scripts/fea_run.sh [job ...]
set -u
RR="$(cd "$(dirname "$0")/.." && pwd)"
DECKS="$RR/scratch/fea/decks"
LOG="$RR/evidence/fea/run_log.csv"
mkdir -p "$RR/evidence/fea"
[[ -f "$LOG" ]] || echo "job,exit_code,wall_s,max_rss_kb,start_utc,ccx_version" > "$LOG"
export OMP_NUM_THREADS=2 CCX_NPROC_EQUATION_SOLVER=2 CCX_NPROC_STIFFNESS=2 CCX_NPROC_RESULTS=2
if [[ $# -gt 0 ]]; then jobs=("$@"); else mapfile -t jobs < "$DECKS/jobs.txt"; fi
ver="$(ccx -v 2>&1 | tr -d '\n' | sed 's/^ *//')"
for job in "${jobs[@]}"; do
  [[ -z "$job" ]] && continue
  d="$RR/scratch/fea/$job"
  mkdir -p "$d"
  cp "$DECKS/$job.inp" "$DECKS/$job.json" "$d/"
  start="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  free -m | awk 'NR==2{print "free_mb_before="$7}'
  ( cd "$d" && /usr/bin/time -v -o "$job.time" ccx -i "$job" > "$job.ccx.log" 2>&1 )
  rc=$?
  wall="$(grep -m1 'Elapsed (wall' "$d/$job.time" | awk '{print $NF}')"
  rss="$(grep -m1 'Maximum resident' "$d/$job.time" | awk '{print $NF}')"
  echo "$job,$rc,$wall,$rss,$start,$ver" >> "$LOG"
  echo "$job rc=$rc wall=$wall rss_kb=$rss"
  tail -n 3 "$d/$job.sta" 2>/dev/null
done
