#!/usr/bin/env bash
set -euo pipefail

task_install_root="$HOME/.local/share/coffee-lid"
task_miniforge="$task_install_root/miniforge3"
task_downloads="$task_install_root/downloads"
mkdir -p "$task_downloads"
if [[ ! -x "$task_miniforge/bin/conda" ]]; then
    task_version=26.9.4-2
    task_asset=Miniforge3-Linux-x86_64.sh
    task_release="https://github.com/conda-forge/miniforge/releases/download/$task_version"
    task_versioned_asset="Miniforge3-$task_version-Linux-x86_64.sh"
    curl --silent --show-error --fail --location --retry 3 \
        "$task_release/$task_versioned_asset.sha256" -o "$task_downloads/$task_versioned_asset.sha256"
    read -r task_expected_hash _ < "$task_downloads/$task_versioned_asset.sha256"
    if ! (cd "$task_downloads" && printf '%s  %s\n' "$task_expected_hash" "$task_asset" | sha256sum --check --status); then
        curl --silent --show-error --fail --location --retry 3 "$task_release/$task_versioned_asset" -o "$task_downloads/$task_asset"
    fi
    (cd "$task_downloads" && printf '%s  %s\n' "$task_expected_hash" "$task_asset" | sha256sum --check)
    bash "$task_downloads/$task_asset" -b -p "$task_miniforge"
fi

task_environment="$task_miniforge/envs/coffee-lid"
if [[ ! -x "$task_environment/bin/python" ]]; then
    "$task_miniforge/bin/mamba" create --yes --prefix "$task_environment" \
        --override-channels --channel conda-forge \
        python=3.12 cadquery numpy scipy matplotlib trimesh meshio pip
else
    "$task_environment/bin/python" -c 'import cadquery, numpy, scipy, matplotlib, trimesh, meshio'
fi
"$task_miniforge/bin/conda" list --prefix "$task_environment" --explicit > "$task_install_root/python-explicit.txt"
"$task_miniforge/bin/conda" env export --prefix "$task_environment" --no-builds > "$task_install_root/environment.yml"
"$task_environment/bin/python" -c 'import sys, cadquery; print(sys.version); print("CadQuery", cadquery.__version__)'
