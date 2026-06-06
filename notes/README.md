# ZTE ZTF32 (P809A23) — Custom TWRP

Custom TWRP recovery for the ZTE ZTF32 / P809A23, a KDDI-JP MSM8909 device.

## Device facts
- SoC: Qualcomm MSM8909 (Cortex-A7, armeabi-v7a), Adreno 304
- Android: 5.1.1 (LMY47V, SDK 22), 512 MB RAM, **3.x kernel, pre-Treble**
- Display: **240x320 QVGA**, panel **ST7789V over SPI**, ro.sf.lcd_density=140
- Stock recovery geometry: pagesize 2048, base 0x80000000, kernel_off 0x00008000,
  ramdisk_off 0x01000000, tags_off 0x00000100; boot/recovery part = 48 MB
- Kernel: stock recovery zImage reused verbatim.
- **DTB: legacy QCDT blob (157696 B) appended after the ramdisk**, referenced by
  the boot header `dt_size` field (offset 0x28). The zImage has NO embedded FDT.
  Extracted to device/.../prebuilt/recovery_dtb.img. Missing DTB => freeze at the
  aboot logo.

## Base branch choice (important)
The TWRP minimal-manifest branch = the AOSP version used to COMPILE TWRP, matched
to the device's SHIPPED Android version (official omni manifest = "devices shipped
with Android 5.1 .. 9.0"). This device shipped 5.1.1, so the base is **twrp-5.1**
(omni). Newer bases are Treble/system-as-root (Android 8.0+) and do NOT boot here:
twrp-12.1 built but the kernel reset right after start (userspace too new for the
3.x kernel). bootable/recovery is TWRP 3.7 on every branch; only the AOSP base
(bionic/init/toolchain) differs.

    repo init -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-5.1 --depth=1

## Build environment (building AOSP 5.1 on a 2026 host)
- **JDK 8** (AOSP 5.1 main.mk requires java 1.7/1.8): portable Temurin 8 in toolchains/
- **python2** (5.1 build scripts are py2): conda env `py27`
- **host gcc 4.6** prebuilt (AOSP 5.1 host toolchain; avoids modern gcc13/binutils
  breakage like -fno-common and the WHOLE-static-lib `ar` path bug). Synced to
  manifest/prebuilts/gcc/linux-x86/host/x86_64-linux-glibc2.11-4.6 (lollipop-mr1-release).
- **32-bit multilib** (5.1 builds some host tools 32-bit):
  `sudo apt install gcc-multilib g++-multilib libc6-dev-i386 lib32z1-dev lib32ncurses-dev`
- patches/ (re-applied by scripts/apply_patches.sh):
  - build-modern-host-cxx-flags.patch: `-fcommon` on HOST cflags; `-std=gnu++1y`
    on TARGET cppflags (TWRP 3.7 uses C++11+, 5.1 default std is older; clang 3.5
    spells C++14 as `gnu++1y`, not `gnu++14`).
- scripts/fix_host_tools.sh: swap the 32-bit prebuilt `bison` for a wrapper around
  the system 64-bit bison (force its own data dir).

## Build
    ./scripts/build.sh        # sync tree, apply patches, fix host tools, make, copy out
Flashable image: **P809A23-twrp-omni51-qcdt.img** (QCDT embedded natively via the
BoardConfig `--dt` mkbootimg arg — 5.1's mkbootimg supports it; no post-process).

## Layout
- device/zte/P809A23/   hand-written device tree (omni_*.mk, embedded.mk base)
- device/.../prebuilt/   zImage + recovery_dtb.img (QCDT)
- toolchains/           portable JDK8
- manifest/             repo-synced AOSP 5.1 + TWRP (gitignored, large)
- patches/, scripts/    reproducible build-env fixes

## Open tunables (verify on first boot)
- TARGET_RECOVERY_PIXEL_FORMAT (RGBX_8888 vs RGB_565 — splash is 16bpp RGB565)
- Theme: TWRP auto-scales the 480x800 portrait_mdpi theme to 240x320 (squished but
  usable); a native 240x320 theme would remove the distortion
- TW_BRIGHTNESS_PATH (guessed lcd-backlight), touch input device, crypto (off)
