#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from flame device
$(call inherit-product, device/xiaomi/flame/device.mk)

# Device identifiers
PRODUCT_DEVICE := flame
PRODUCT_NAME := lineage_flame
PRODUCT_BRAND := Redmi
PRODUCT_MANUFACTURER := Xiaomi

# GMS
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
