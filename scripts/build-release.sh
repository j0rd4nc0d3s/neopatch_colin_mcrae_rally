#!/usr/bin/env bash
# Builds the zip a user downloads from a GitHub release.
# Usage: scripts/build-release.sh <version>      e.g. scripts/build-release.sh v1.0.0
# Packs only the committed files the user needs (not tools/, .github/ or scripts/).
set -euo pipefail

version="${1:?usage: $0 <version>   e.g. v1.0.0}"
cd "$(dirname "$0")/.."

name="neopatch_colin_mcrae_rally-${version}"
out="dist/${name}.zip"
mkdir -p dist

git archive --format=zip --prefix="${name}/" -o "$out" HEAD -- \
  neopatches.bat neopatches.ps1 game.txt \
  patches profiles options dgvoodoo xidi \
  README.md README.es.md LICENSE

echo "Built $out"
unzip -l "$out"
