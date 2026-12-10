#
# Copyright (C) 2018-2020 The LineageOS Project
# Copyright (C) 2020 The PixelExperience Project
#
# SPDX-License-Identifier: Apache-2.0
#

BOARD_VENDOR := xiaomi

DEVICE_PATH := device/xiaomi/violet

# Inherit from sm6150-common
include device/xiaomi/sm6150-common/BoardConfigCommon.mk

# Audio
AUDIO_FEATURE_ENABLED_GEF_SUPPORT := true
AUDIO_FEATURE_ENABLED_INSTANCE_ID := true
BOARD_USES_ALSA_AUDIO := true

# Display
TARGET_SCREEN_DENSITY := 440
TARGET_HAS_HDR_DISPLAY := false
TARGET_HAS_WIDE_COLOR_DISPLAY := false

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/configs/hidl/manifest.xml

# Kernel
BOARD_KERNEL_CMDLINE += androidboot.fstab_suffix=emmc

TARGET_KERNEL_CONFIG := violet_defconfig

# MiuiCamera
-include vendor/miuicamera-violet/BoardConfig.mk

# Dolby
-include vendor/oneplus/dolby/BoardConfigDolby.mk

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 0x04000000
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_DTBOIMG_PARTITION_SIZE := 0x0800000
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864

BOARD_SUPER_PARTITION_CUST_DEVICE_SIZE := 872415232
BOARD_SUPER_PARTITION_SYSTEM_DEVICE_SIZE := 3758096384
BOARD_SUPER_PARTITION_VENDOR_DEVICE_SIZE := 2147483648

# Stock Super Partition (6.7GB)
BOARD_SUPER_PARTITION_SIZE := 6777995264
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 6773800960 # (BOARD_SUPER_PARTITION_SIZE - 4MiB overhead)

BOARD_SUPER_PARTITION_BLOCK_DEVICES := cust system vendor
BOARD_SUPER_PARTITION_METADATA_DEVICE := system

# Platform
TARGET_BOARD_PLATFORM_GPU := qcom-adreno612

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Security
VENDOR_SECURITY_PATCH := 2021-08-01

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Inherit from the proprietary version
include vendor/xiaomi/violet/BoardConfigVendor.mk

# Use erofs for system to compress it and save space
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs

ifeq ($(WITH_GMS),true)
    # GMS Build: Compress everything so Android 17 + Google Apps fits in 6.7GB
    BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := erofs
    BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := erofs
else
    # Vanilla Build: ext4 with fixed partition size so GApps fit without manual resize
    BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
    BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4

    # CRITICAL: Force product partition to 1.5 GB (filesystem will be created at this full size)
    BOARD_PRODUCTIMAGE_PARTITION_SIZE := 1610612736  # 1.5 GB

    # System_ext can use reserved size (smaller)
    BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 536870912  # 512 MB

    # Let mke2fs calculate inode count automatically
    BOARD_PRODUCTIMAGE_EXTFS_INODE_COUNT := -1
endif
