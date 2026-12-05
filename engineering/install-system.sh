#!/usr/bin/env bash
set -euo pipefail

if [[ $(id -u) != 0 ]]; then
    printf 'Run this installer as root inside Ubuntu 24.04.\n' >&2
    exit 1
fi
. /etc/os-release
if [[ $ID != ubuntu || $VERSION_ID != 24.04 ]]; then
    printf 'This installer targets Ubuntu 24.04.\n' >&2
    exit 1
fi
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends ca-certificates curl bzip2 xz-utils

# Scope the upstream signing key to this repository.
task_key=$(mktemp)
trap 'rm -f "$task_key"' EXIT
curl --fail --location --retry 3 https://dl.openfoam.org/gpg.key -o "$task_key"
install -m 0644 "$task_key" /usr/share/keyrings/coffee-lid-openfoam.asc
printf '%s\n' 'deb [arch=amd64 signed-by=/usr/share/keyrings/coffee-lid-openfoam.asc] http://dl.openfoam.org/ubuntu noble main' > /etc/apt/sources.list.d/coffee-lid-openfoam.list
apt-get update
apt-get install -y --no-install-recommends \
    gmsh calculix-ccx openfoam14 paraview python3-paraview prusa-slicer xvfb xauth

task_script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
install -m 0755 "$task_script_dir/run.sh" /usr/local/bin/coffee-engineering
dpkg-query -W -f='${binary:Package}\t${Version}\n' \
    gmsh calculix-ccx openfoam14 paraview python3-paraview prusa-slicer
