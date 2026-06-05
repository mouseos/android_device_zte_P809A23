#!/usr/bin/env bash
# Re-apply local build-tree patches after a fresh repo sync.
set -e
HERE="$(cd "$(dirname "$0")/.." && pwd)"

# 1) libbinder arm32 version-script: drop 3 stale 32-bit binder symbols
cd "$HERE/manifest/frameworks/native"
if grep -q "_ZN7android14IPCThreadState10freeBufferEPNS_6ParcelEPKhjPKyj;" libs/binder/libbinder.arm32.map; then
  patch -p1 < "$HERE/patches/frameworks_native-libbinder-arm32-map.patch"
  echo "applied: libbinder arm32 map"
else
  echo "skip: libbinder arm32 map (already applied)"
fi

# 2) recovery packaging: merge real /vendor /odm /product into /system (non-treble)
cd "$HERE/manifest/build/make"
if ! grep -q "Non-treble: relocate any real /vendor" core/Makefile; then
  patch -p1 < "$HERE/patches/build_make-recovery-nontreble-vendor-merge.patch"
  echo "applied: build/make recovery vendor merge"
else
  echo "skip: build/make recovery vendor merge (already applied)"
fi
