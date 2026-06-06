#!/usr/bin/env bash
# Re-apply build-tree patches after a fresh repo sync (twrp-5.1 / omni base).
set -e
HERE="$(cd "$(dirname "$0")/.." && pwd)"
cd "$HERE/manifest/build"
if ! grep -q "Restore -fcommon" core/combo/HOST_linux-x86.mk; then
  patch -p1 < "$HERE/patches/build-modern-host-cxx-flags.patch"
  echo "applied: modern-host/c++ flags (-fcommon host, -std=gnu++1y target)"
else
  echo "skip: modern-host/c++ flags (already applied)"
fi
