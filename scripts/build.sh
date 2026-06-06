#!/usr/bin/env bash
# Full TWRP build pipeline for ZTE ZTF32 (P809A23) on the twrp-5.1 (omni) base,
# which matches the device's shipped Android 5.1.1 (pre-Treble, 3.x kernel).
#
# Prereqs (one-time, see notes/README.md):
#   - portable JDK8 at toolchains/jdk8u*/ (AOSP 5.1 needs java 1.7/1.8)
#   - conda env 'py27' (AOSP 5.1 build scripts need python2)
#   - host gcc4.6 prebuilt synced into manifest/prebuilts/gcc/linux-x86/host/...
#   - system 32-bit multilib (gcc-multilib g++-multilib libc6-dev-i386 lib32z1-dev)
set -e
HERE="$(cd "$(dirname "$0")/.." && pwd)"

"$HERE/scripts/sync_device_tree.sh"
"$HERE/scripts/apply_patches.sh"
"$HERE/scripts/fix_host_tools.sh"

export JAVA_HOME="$(ls -d "$HERE"/toolchains/jdk8u*/ 2>/dev/null | head -1)"
export PATH="/home/yuma/miniconda3/envs/py27/bin:$JAVA_HOME/bin:$PATH"
export LC_ALL=C

cd "$HERE/manifest"
source build/envsetup.sh >/dev/null
lunch omni_P809A23-eng >/dev/null
make -j"$(nproc)" recoveryimage

OUT="$HERE/manifest/out/target/product/P809A23/recovery.img"
FINAL="$HERE/P809A23-twrp-omni51-qcdt.img"   # QCDT already embedded via --dt
cp -f "$OUT" "$FINAL"
echo "=> flashable image: $FINAL"
