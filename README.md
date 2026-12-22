# OrangeFox Recovery R12.0 — Infinix Note 30 (`X6833B`)

[![Download Latest](https://img.shields.io/github/v/release/Rimsovannara/ofox_device_infinix_X6833B?label=Download%20OrangeFox&style=for-the-badge&color=FF6D00)](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/latest)

Standalone **OrangeFox Recovery R12.0 (`fox_12.1`)** device tree for **Infinix Note 30 (`X6833B`, MediaTek Helio G99 `MT6789`)**, targeting **Android 14 / XOS 14 (`240703V808`)**.

> **Tested & Booted Live on Real `X6833B` Hardware** — Clean boot, Novatek `NT36672E` touch (`fw_ver=0x22`), full `1080×2460` display & backlight (`2047/4095`), FBEv2 decryption (Android 14–17), USB ADB / Sideload / MTP, and Virtual A/B dynamic partition flashing all verified working.

---

## Recovery Details

| Item | Value |
| :--- | :--- |
| **Device** | Infinix Note 30 (`X6833B`, `MT6789`) |
| **Firmware Base** | Android 14 (`240703V808`, GKI `5.10.209`) |
| **Partition** | `vendor_boot` (`64 MiB`, header v4) |
| **Ramdisk Size** | `51.19 / 64.00 MiB` |
| **Status** | **Tested & Booted Live** |

---

## Downloads

- **Latest Release (Android 14):** [`v2.0-A14-240703V808`](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/tag/v2.0-A14-240703V808) *(CI `47616690007`)*
- **Image:** [`vendor_boot.img`](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/download/v2.0-A14-240703V808/vendor_boot.img) (`64 MiB`)
- **Flashable ZIP:** [Download ZIP](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/download/v2.0-A14-240703V808/OrangeFox-R12.0_A14-Unofficial-X6833B.zip)
- **Android 13 Legacy (`230113V298`):** [`v1.0-A13-230113V298`](https://github.com/Rimsovannara/ofox_device_infinix_X6833B/releases/tag/v1.0-A13-230113V298)

<details>
<summary><b>SHA-256 Checksum (`vendor_boot.img`)</b></summary>

```text
d1fb2cdc4536672e7bd245155f14fbb729530b30264eaf3ffa662dbfa104121e
```

</details>

---

## Quick Flash Guide

Requires an unlocked bootloader. Always back up stock `vendor_boot` first.

```bash
adb reboot bootloader
fastboot flash vendor_boot vendor_boot.img
fastboot reboot recovery
```

> On A/B devices, `fastboot flash vendor_boot` writes to the active slot (or specify `vendor_boot_a` / `vendor_boot_b`).

---

<details>
<summary><b>Verified Hardware & Features</b></summary>

- **Touchscreen (`NT36672E`):** Bundles all 5 stock `/vendor/firmware/novatek_ts_fw*.bin` blobs + patched `transsion_touch.ko` (`fw_ver=0x22`, `PID=0x6292`).
- **Display & Haptics:** Native `1080×2460` IPS LCD, 12-bit backlight (`2047/4095`), and AWINIC `aw8622x` haptics.
- **Storage & Decryption:** Virtual A/B `snapuserd`, `super` (`10.17 GB`, `erofs` + `ext4`), FBEv2 + Trustonic KeyMint/Gatekeeper decryption, ADB, Sideload, MTP, and `fastbootd`.

</details>

---

*Built, tested, and booted live on `X6833B` by **RimSovannra**.*
