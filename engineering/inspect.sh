#!/usr/bin/env bash
set -eu
id
uname -m
df -h /
free -h
for task_tool in python3 conda mamba gmsh ccx foamRun blockMesh pvpython pvbatch prusa-slicer curl; do
    command -v "$task_tool" || true
done
dpkg-query -W -f='${binary:Package} ${Version}\n' python3 gmsh calculix-ccx paraview python3-paraview prusa-slicer openfoam14 2>/dev/null || true
if [[ -f /etc/apt/sources.list.d/ubuntu.sources ]]; then
    grep '^Components:' /etc/apt/sources.list.d/ubuntu.sources
fi
