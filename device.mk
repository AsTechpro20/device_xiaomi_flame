#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# API levels
BOARD_SHIPPING_API_LEVEL := 31
PRODUCT_SHIPPING_API_LEVEL := 34

# Audio
PRODUCT_PACKAGES += \
    android.hardware.audio.core-V1-ndk.vendor

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/audio/audio_effects_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_ravelin/audio_effects_config.xml \
    $(LOCAL_PATH)/audio/vendor_audio_interfaces.xml:$(TARGET_COPY_OUT_VENDOR)/etc/vendor_audio_interfaces.xml

# Boot animation
TARGET_SCREEN_HEIGHT := 1640
TARGET_SCREEN_WIDTH := 720

# Dolby
$(call inherit-product, $(LOCAL_PATH)/dolby/dolby.mk)

PRODUCT_PACKAGES += \
    LunarisDolby

# Overlay
PRODUCT_PACKAGES += \
    FrameworkResFlame \
    SettingsProviderResFlamePoco \
    SettingsProviderResFlameRedmi \
    SettingsProviderResFlameRedmiCN \
    SystemUIResFlame \
    WifiResFlamePoco \
    WifiResFlameRedmi \
    WifiResFlameRedmiCN

# Rootdir
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.flame.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.flame.rc

# System properties
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/properties/sku/,$(TARGET_COPY_OUT_ODM)/etc)

# Inherit from xiaomi sm4450-common
$(call inherit-product, device/xiaomi/sm4450-common/common.mk)

# Include the proprietary files flame-vendor.mk.
$(call inherit-product, vendor/xiaomi/flame/flame-vendor.mk)
