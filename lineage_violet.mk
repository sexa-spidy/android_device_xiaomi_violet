# # Copyright (C) 2018-2024 The LineageOS Project
# Copyright (C) 2020 The PixelExperience Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Resurrected Remix OS Build Flags
# (Reference: https://github.com/ResurrectedRemixOS)

# Maintainer identity (shown in About phone / update info)
RR_MAINTAINER := oggy                      # <-- change to your name/handle

# Google services (set to false for a vanilla/GApps-free build)
WITH_GMS := false

# Feature flags
TARGET_FACE_UNLOCK_SUPPORTED := true               # Sense face unlock
TARGET_EXCLUDES_AUDIOFX := true                    # Dolby is present, skip AudioFX
TARGET_SUPPORTS_BLUR := true                       # required by Liquid Glass
TARGET_SUPPORTS_QUICK_TAP := true                  # double-tap back (GMS builds)
TARGET_INCLUDE_LIVE_WALLPAPERS := true             # Pixel live wallpapers (GMS)

# Panel resolution (Redmi Note 7 Pro: 1080 x 2340)
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2340

# Boot animation resolution
TARGET_BOOT_ANIMATION_RES := 1080

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from violet device
$(call inherit-product, device/xiaomi/violet/device.mk)

# Inherit common Resurrected Remix stuff
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := rr_violet
PRODUCT_DEVICE := violet
PRODUCT_BRAND := xiaomi
PRODUCT_MODEL := Redmi Note 7 Pro
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="violet-user 10 QKQ1.190915.002 V12.5.1.0.QFHINXM release-keys" \
    BuildFingerprint="xiaomi/violet/violet:10/QKQ1.190915.002/V12.5.1.0.QFHINXM:user/release-keys" \
    DeviceProduct=violet \
    SystemName=violet

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
