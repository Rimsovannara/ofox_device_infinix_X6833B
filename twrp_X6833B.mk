#
# Copyright (C) 2023 The Android Open Source Project
# Copyright (C) 2023-2026 The OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit device configuration
$(call inherit-product, device/infinix/X6833B/device.mk)

# Inherit OrangeFox device settings
$(call inherit-product-if-exists, device/infinix/X6833B/fox_X6833B.mk)

# Inherit common TWRP/OrangeFox configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Product Specifics
PRODUCT_DEVICE := X6833B
PRODUCT_NAME := twrp_X6833B
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix X6833B
PRODUCT_MANUFACTURER := INFINIX

PRODUCT_GMS_CLIENTID_BASE := android-infinix

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="sys_tssi_64_armv82_infinix-user 13 TP1A.220624.014 219987 release-keys"

BUILD_FINGERPRINT := Infinix/X6833B-GL/Infinix-X6833B:13/TP1A.220624.014/230113V299:user/release-keys
