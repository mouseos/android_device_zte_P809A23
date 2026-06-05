#!/usr/bin/env bash
# Copy the canonical device tree (git-tracked) into the gitignored manifest/ build area.
set -e
HERE="$(cd "$(dirname "$0")/.." && pwd)"
rm -rf "$HERE/manifest/device/zte/P809A23"
mkdir -p "$HERE/manifest/device/zte"
cp -a "$HERE/device/zte/P809A23" "$HERE/manifest/device/zte/P809A23"
echo "synced device tree -> manifest/device/zte/P809A23"
