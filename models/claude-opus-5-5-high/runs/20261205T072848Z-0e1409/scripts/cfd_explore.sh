#!/usr/bin/env bash
# Exploration helper: list tutorial files used as templates (read-only).
T=$FOAM_TUTORIALS/incompressibleVoF
echo "FOAM_TUTORIALS=$FOAM_TUTORIALS WM_PROJECT_VERSION=$WM_PROJECT_VERSION"
ls $T
for c in sloshingTank2D damBreakLaminar; do
  find $T/$c -type f | sort
done
for f in "$@"; do echo "===== $f"; cat "$T/$f"; done
