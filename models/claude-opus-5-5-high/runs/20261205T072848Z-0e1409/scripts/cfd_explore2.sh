#!/usr/bin/env bash
# Exploration helper: check availability/syntax of OpenFOAM-14 features (read-only).
P=$WM_PROJECT_DIR
D=$P/src/pointMeshMovers/solidBodyMotionFunctions
sed -n 88,125p $D/sixDoFMotion/sixDoFMotion.C
sed -n '/Description/,/SourceFiles/p' $P/src/meshTools/zoneGenerators/face/plane/*.H
ls $P/src/meshTools/zoneGenerators/cell
grep -rl "type *plane;" $P/tutorials --include=createZonesDict | head -3
f=$(grep -rl "type *plane;" $P/tutorials --include=createZonesDict | head -1); cat "$f"
grep -rl "box" $P/tutorials --include=createZonesDict | head -2
