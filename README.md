# OrangeFox Recovery Device Tree for Infinix Note 30 (`X6833B`) — Android 13

Standalone OrangeFox Recovery (`fox_12.1` / R12.0) device tree for the **Infinix Note 30 (`X6833B`, MediaTek MT6789 / Helio G99)** targeting **Android 13 / XOS 13.0.0** (`X6833B-H894DEFGHI-T-GL-230113V299` / vendor `230113V298`, GKI kernel `5.10.136`).

## Prebuilt Download (Tested on Android 13)

Download the verified working `vendor_boot.img` directly from [GitHub Releases](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/latest):
- Direct link (`v1.0-A13-230113V298`): [`vendor_boot.img`](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/download/v1.0-A13-230113V298/vendor_boot.img) (`64 MiB`, SHA-256 `5f3a7c63038c351378d0bd4c3c4f3cd50be8587bc9aaf2179f0a76d6b11b4ecb`)

## Device Specifications

| Component | Verified Value (`230113V298` / XOS 13) |
| --- | --- |
| Device / Model | `Infinix-X6833B` / `Infinix X6833B` (`Infinix NOTE 30`) |
| SoC | MediaTek MT6789 (Helio G99) |
| Kernel / Modules | GKI `5.10.136-android12-9` (202 stock `230113V298` `.ko` modules) |
| Display | `1080 x 2460` (`480` dpi), center punch-hole cutout (`108` px), max backlight `4095` |
| Recovery Partition | Virtual A/B — Recovery in `vendor_boot` (`64 MiB`, header v4) |
| Encryption | Android 13 FBEv2 (`aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized`) + Metadata Encryption + Trustonic KeyMint/Gatekeeper |
| Haptics | AWINIC `aw8622x_haptic` (`/sys/class/leds/vibrator_single`) |
| Super Partition | `10,175,676,416` B (`main` max `10,173,579,264` B; `erofs` + `ext4` fallback) |

## What Works on Android 13 (XOS 13)

- **Booting into OrangeFox & Normal Android 13 Boot**: Exact `230113V298` `5.10.136` kernel modules (`vermagic=5.10.136-android12-9-g4b6362d0a9b8-dirty`), exact `230113V298` DTB (`209,006` B), Virtual A/B `snapuserd`, and bootloader-compliant `LK_RAMDISK_SIZE` (`< 64 MiB` total with `boot` ramdisk).
- **Touchscreen in Recovery**: `touch/transsion_touch_patched.ko` patches `tran_tp_get_boot_mode` in the `230113V298` `transsion_touch.ko` so touch initializes in recovery mode without CRC mismatch.
- **Android 13 Decryption (FBEv2 + KeyMint)**: Stock `230113V298` Trustonic `mcDriverDaemon`, `libMcClient.so`, `android.hardware.security.keymint-service.trustonic`, `android.hardware.gatekeeper@1.0-service`, and all 26 `230113V298` `mcRegistry` trustlets.
- **USB ADB, Sideload, MTP & Fastbootd**: Fixed `init.recovery.usb.rc` triggers and `android.hardware.fastboot@1.0-impl-mock` + `fastbootd`.
- **Haptics, Display & Cutout**: Exact `1080x2460` / `108px` notch layout (`OF_SCREEN_H=2460`, `OF_STATUS_H=108`), `4095` brightness, and AWINIC `vibrator_single` patch.
- **Full Partition Backup & Logical Image Flashing**: Includes `boot`, `vendor_boot`, `vbmeta*`, `dtbo`, `proinfo`, `nvram`, `nvdata`, `nvcfg`, `protect_f`, `protect_s`, `persist`, and logical `*_image` targets.

## Building from Source (`fox_12.1`)

```bash
git clone https://gitlab.com/OrangeFox/sync.git ~/orangefox_sync
cd ~/orangefox_sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1

cd ~/fox_12.1
git clone https://github.com/Rimsovannara/ofox_device_infinix_X6833B -b fox_12.1 device/infinix/X6833B

source build/envsetup.sh
export ALLOW_MISSING_DEPENDENCIES=true
lunch twrp_X6833B-eng
mka -j$(nproc --all) adbd vendorbootimage
```

Automated builds are configured in `.github/workflows/Build OrangeFox.yml` (push or manual `workflow_dispatch`).

## Flashing & Rollback

Always back up your stock `vendor_boot` before flashing:

```bash
# Flash to active slot via fastboot (bootloader must be unlocked)
fastboot flash vendor_boot vendor_boot.img
fastboot reboot recovery

# Rollback to stock vendor_boot if needed
fastboot flash vendor_boot stock_vendor_boot_a_230113V298.img
fastboot reboot
```

## Credits

- [OrangeFox Recovery Project](https://gitlab.com/OrangeFox)
- [TeamWin Recovery Project](https://github.com/TeamWin)
- [Shivelight](https://github.com/Shivelight/recovery_device_infinix_X6833B) & [transsion-mt6789-recovery](https://github.com/transsion-mt6789-recovery) for MT6789 base research and haptics/bootctrl references.
