#!/bin/bash
#
# OrangeFox build setup for Infinix Note 30 (X6833B) - Android 13
#

FDEVICE="X6833B"

fox_get_target_device() {
    if echo "$BASH_SOURCE" | grep -q "/$FDEVICE/"; then
        FOX_BUILD_DEVICE="$FDEVICE"
    elif set | grep BASH_ARGV | grep -w "$FDEVICE" >/dev/null 2>&1; then
        FOX_BUILD_DEVICE="$FDEVICE"
    elif echo "${BASH_SOURCE[0]}" | grep -q "/$FDEVICE/"; then
        FOX_BUILD_DEVICE="$FDEVICE"
    elif echo "$0" | grep -q "$FDEVICE"; then
        FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" ] && [ -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

# Clone gflags if missing on minimal manifest (needed for snapuserd)
if [ ! -d "external/gflags" ]; then
    git clone --depth=1 https://android.googlesource.com/platform/external/gflags/ -b android-12.1.0_r4 external/gflags || true
fi

# Patch haptics path for Infinix / AWINIC vibrator_single
if [ -d "bootable/recovery" ]; then
    PATCH_FILE="../../device/infinix/X6833B/patches/0001-Change-haptics-activation-file-path.patch"
    if [ -f "device/infinix/X6833B/patches/0001-Change-haptics-activation-file-path.patch" ]; then
        (
            cd bootable/recovery || exit 0
            if git apply --reverse --check "$PATCH_FILE" >/dev/null 2>&1; then
                echo "OK: haptics path already patched"
            elif git apply "$PATCH_FILE" >/dev/null 2>&1; then
                echo "OK: patched minuitwrp/events.cpp for vibrator_single"
            else
                echo "WARN: haptics patch could not be applied (upstream may already support it)"
            fi
        )
    fi
fi

if [ "$1" = "$FDEVICE" ] || [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export TARGET_DEVICE_ALT="Infinix-X6833B,X6833B"
    export OF_MAINTAINER="Rimsovannara"
    export FOX_VARIANT="A13"
    export FOX_AB_DEVICE=1
    export FOX_VIRTUAL_AB_DEVICE=1
    export FOX_VENDOR_BOOT_RECOVERY=1
    export OF_NO_REFLASH_CURRENT_ORANGEFOX=1
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
    export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
    export OF_SCREEN_H=2460
    export OF_STATUS_H=108
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_CLOCK_POS=1
    export OF_HIDE_NOTCH=1
    export OF_ALLOW_DISABLE_NAVBAR=0
    export OF_DEFAULT_KEYMASTER_VERSION=4.1
    export OF_SUPPORT_VBMETA_AVB2_PATCHING=1
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_UNBIND_SDCARD_F2FS=1
    export OF_WIPE_METADATA_AFTER_DATAFORMAT=1
    export OF_BIND_MOUNT_SDCARD_ON_FORMAT=1
    export OF_LOOP_DEVICE_ERRORS_TO_LOG=1
    export FOX_USE_DATA_RECOVERY_FOR_SETTINGS=1
    export FOX_SETTINGS_ROOT_DIRECTORY=/data/recovery
    export FOX_MISCELLANEOUS_ROOT_DIRECTORY=/sdcard
    export OF_USE_LZ4_COMPRESSION=1
    export OF_ENABLE_LPTOOLS=1
    export OF_ENABLE_ALL_PARTITION_TOOLS=1
    export OF_USE_DMCTL=1
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_LZ4_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_ZSTD_BINARY=1
    export FOX_USE_NANO_EDITOR=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_DELETE_AROMAFM=1
    export FOX_DELETE_MAGISK_ADDON=1
    export FOX_DELETE_INITD_ADDON=1
    export OF_QUICK_BACKUP_LIST="/boot;/vendor_boot;/data;"
    export OF_DISABLE_OTA_MENU=1
    export OF_FLASHLIGHT_ENABLE=0
    export LC_ALL="C"
fi
