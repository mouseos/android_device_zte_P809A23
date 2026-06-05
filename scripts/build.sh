#!/usr/bin/env bash
# Full TWRP build pipeline for ZTE ZTF32 (P809A23):
#   sync device tree -> reapply build-tree patches -> mka recoveryimage
#   -> append legacy QCDT DTB (this aboot needs it; see repack_with_qcdt.py)
set -e
HERE="$(cd "$(dirname "$0")/.." && pwd)"

"$HERE/scripts/sync_device_tree.sh"
"$HERE/scripts/apply_patches.sh"

cd "$HERE/manifest"
export ALLOW_MISSING_DEPENDENCIES=true LC_ALL=C
source build/envsetup.sh >/dev/null
lunch twrp_P809A23-eng >/dev/null
mka recoveryimage

OUT="$HERE/manifest/out/target/product/P809A23/recovery.img"
FINAL="$HERE/P809A23-twrp-3.7.1_12-qcdt.img"
"$HERE/scripts/repack_with_qcdt.py" "$OUT" \
    "$HERE/device/zte/P809A23/prebuilt/recovery_dtb.img" "$FINAL"
echo "=> flashable image: $FINAL"
