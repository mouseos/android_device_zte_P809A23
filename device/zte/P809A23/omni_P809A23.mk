# Product makefile for ZTE ZTF32 (P809A23) - TWRP on twrp-5.1 (omni) base.
# Matches the device's shipped Android 5.1.1 (pre-Treble, no GSI/system-as-root).

# Minimal recovery-only base
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)

PRODUCT_DEVICE := P809A23
PRODUCT_NAME := omni_P809A23
PRODUCT_BRAND := ZTE
PRODUCT_MODEL := ZTF32
PRODUCT_MANUFACTURER := ZTE
