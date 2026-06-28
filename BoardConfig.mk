#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/flame

# Display
TARGET_SCREEN_DENSITY := 320

# Init
$(call soong_config_set,libinit,vendor_init_lib,//$(DEVICE_PATH):init_xiaomi_flame)

# Partitions
BOARD_DTBOIMG_PARTITION_SIZE := 24117248
BOARD_SUPER_PARTITION_SIZE := 7725907968

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB := device/xiaomi/sm4450-common/rootdir/etc/fstab.default

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# VINTF
DEVICE_MANIFEST_RAVELIN_FILES += device/xiaomi/sm4450-common/vintf/manifest_dsds.xml

DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/vintf/compatibility_matrix.device.xml

# Vendor security patch
VENDOR_SECURITY_PATCH := 2026-09-05

# Inherit from xiaomi sm4450-common
include device/xiaomi/sm4450-common/BoardConfigCommon.mk

# Include the proprietary files BoardConfig.
include vendor/xiaomi/flame/BoardConfigVendor.mk
