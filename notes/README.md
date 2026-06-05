# ZTE ZTF32 (P809A23) — Custom TWRP

Custom TWRP recovery for the ZTE ZTF32 / P809A23, a KDDI-JP MSM8909 device.

## Device facts
- SoC: Qualcomm MSM8909 (Cortex-A7, armeabi-v7a), Adreno 304
- Android: 5.1.1 (LMY47V, SDK 22), 512 MB RAM
- Display: **240x320 QVGA**, ro.sf.lcd_density=140, Synaptics DSX touch (qhd=false)
- Stock recovery geometry: pagesize 2048, base 0x80000000, kernel_off 0x00008000,
  ramdisk_off 0x01000000, tags_off 0x00000100; boot/recovery part = 48 MB
- Kernel: stock recovery zImage reused verbatim (DTB embedded inside the blob —
  no separate dt.img, no appended FDT). Avoids a kernel source build.

## Approach
Source build via TWRP minimal manifest (omni/twrp). Device tree hand-written
(twrpdtgen rejects this device: no ro.product.first_api_level on A5.1.1).

## Layout
- device/zte/P809A23/   hand-written device tree
- prebuilt/             stock images kept for reference (stock_recovery.img)
- manifest/             repo-synced TWRP source (gitignored, huge)
- out/                  build output (gitignored)
- scripts/              helper scripts

## Open tunables (verify on first boot)
- TARGET_RECOVERY_PIXEL_FORMAT (RGBX_8888 vs RGB_565 — splash is 16bpp)
- TW_BRIGHTNESS_PATH (guessed lcd-backlight; confirm on device)
- Theme: no stock TWRP theme fits 240x320; needs a custom/scaled portrait_mdpi
- Touch input device / TW_INPUT_BLACKLIST
- Crypto (data is encryptable=footer) — left disabled initially
