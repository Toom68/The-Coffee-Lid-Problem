#!/usr/bin/env bash
# Shared entry point for Windows terminal agents and interactive WSL sessions.
set -eo pipefail
task_env="${COFFEE_LID_ENV:-$HOME/.local/share/coffee-lid/miniforge3/envs/coffee-lid}"
if [[ $# == 0 ]]; then
    printf 'Usage: coffee-engineering <command> [arguments...]\n'
    printf 'Examples: python model.py | gmsh --version | foamRun -help\n'
    exit 0
fi
if [[ -f /opt/openfoam14/etc/bashrc ]]; then
    . /opt/openfoam14/etc/bashrc
fi
export PATH="$task_env/bin:$PATH"
export PYTHONNOUSERSITE=1
export MPLBACKEND="${MPLBACKEND:-Agg}"
case "$1" in
    prusa-slicer)
        shift
        exec xvfb-run -a /usr/bin/prusa-slicer "$@"
        ;;
    pvpython|pvbatch)
        task_program="$1"
        shift
        exec xvfb-run -a "/usr/bin/$task_program" --force-offscreen-rendering "$@"
        ;;
    *)
        exec "$@"
        ;;
esac
