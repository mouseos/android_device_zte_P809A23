# Product makefile for ZTE ZTF32 (P809A23) TWRP build

# Inherit AOSP base then TWRP common config
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_default.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

# Legacy non-treble device (Android 5.1.1 predates Treble): merge vendor
# vintf/sepolicy into /system so no real /vendor is created in the recovery
# ramdisk (avoids the vendor-symlink-vs-dir packaging conflict).
PRODUCT_FULL_TREBLE_OVERRIDE := false

# Device identifiers
PRODUCT_DEVICE := P809A23
PRODUCT_NAME := twrp_P809A23
PRODUCT_BRAND := ZTE
PRODUCT_MODEL := ZTF32
PRODUCT_MANUFACTURER := ZTE

PRODUCT_GMS_CLIENTID_BASE := android-zte

# Match stock fingerprint for assertions
PRODUCT_BUILD_PROP_OVERRIDES += \
    BUILD_FINGERPRINT="ZTE/ZTF32_jp_kdi/P809A23:5.1.1/LMY47V/20210828.163906:user/test-keys" \
    PRIVATE_BUILD_DESC="ZTF32_jp_kdi-user 5.1.1 LMY47V 20210828.163906 test-keys"

PRODUCT_DEVICE_PATH := device/zte/P809A23
