#
# BoardConfig.mk for ZTE ZTF32 (P809A23) - TWRP recovery
# SoC: Qualcomm MSM8909 (Cortex-A7), Android 5.1.1 base, 240x320 QVGA, 512MB RAM
#

DEVICE_PATH := device/zte/P809A23

# Platform
TARGET_BOARD_PLATFORM := msm8909
TARGET_BOARD_PLATFORM_GPU := qcom-adreno304

# Non-treble device (Android 5.1.1, no separate vendor partition):
# keep vendor under /system so root/vendor -> /system/vendor symlink resolves
# and HAL vintf/selinux files don't collide with the symlink in the ramdisk.
TARGET_COPY_OUT_VENDOR := system/vendor

# Architecture
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a7
TARGET_CPU_SMP := true
ARCH_ARM_HAVE_TLS_REGISTER := true

# Bootloader / Assert
TARGET_BOOTLOADER_BOARD_NAME := MSM8909
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
TARGET_OTA_ASSERT_DEVICE := P809A23,ZTF32,orion

# Kernel - reuse stock recovery kernel (DTB is embedded in this blob)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/zImage
BOARD_KERNEL_IMAGE_NAME := zImage
TARGET_KERNEL_SOURCE :=
BOARD_KERNEL_BASE        := 0x80000000
BOARD_KERNEL_PAGESIZE    := 2048
BOARD_KERNEL_OFFSET      := 0x00008000
BOARD_RAMDISK_OFFSET     := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_KERNEL_SECOND_OFFSET := 0x00f00000
BOARD_KERNEL_CMDLINE := console=ttyHSL0,115200,n8 androidboot.console=ttyHSL0 androidboot.hardware=qcom user_debug=31 msm_rtb.filter=0x3F ehci-hcd.park=3 androidboot.bootdevice=7824900.sdhci lpm_levels.sleep_disabled=1 earlyprintk
BOARD_MKBOOTIMG_ARGS := --kernel_offset $(BOARD_KERNEL_OFFSET) --ramdisk_offset $(BOARD_RAMDISK_OFFSET) --tags_offset $(BOARD_KERNEL_TAGS_OFFSET) --pagesize $(BOARD_KERNEL_PAGESIZE)

# Partition sizes (bytes) from rawprogram0.xml
BOARD_BOOTIMAGE_PARTITION_SIZE     := 50331648
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 50331648
BOARD_SYSTEMIMAGE_PARTITION_SIZE   := 1946157056
BOARD_CACHEIMAGE_PARTITION_SIZE    := 419430400
BOARD_USERDATAIMAGE_PARTITION_SIZE := 973602816
BOARD_FLASH_BLOCK_SIZE := 131072

# Filesystem
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_SUPPRESS_SECURE_ERASE := true

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"
BOARD_HAS_NO_SELECT_BUTTON := true
TARGET_USES_MKE2FS := true

# TWRP configuration
TW_THEME := portrait_mdpi
DEVICE_RESOLUTION := 240x320
RECOVERY_SDCARD_ON_DATA := true
TW_EXTERNAL_STORAGE_PATH := "/external_sd"
TW_EXTERNAL_STORAGE_MOUNT_POINT := "external_sd"
TW_INTERNAL_STORAGE_PATH := "/data/media/0"
TW_INTERNAL_STORAGE_MOUNT_POINT := "0"
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 162
TW_NO_REBOOT_BOOTLOADER := true
TW_HAS_DOWNLOAD_MODE := false
TW_EXCLUDE_SUPERSU := true
TW_EXCLUDE_MTP := true
TW_INPUT_BLACKLIST := "hbtp_vm"
BOARD_USES_RECOVERY_AS_BOOT := false
TW_USE_TOOLBOX := true
TW_EXCLUDE_TWRPAPP := true

# Crypto (data is encryptable=footer; leave off until verified)
TW_INCLUDE_CRYPTO := false

# Workarounds for old platform
ALLOW_MISSING_DEPENDENCIES := true
LZMA_RAMDISK_TARGETS := recovery
