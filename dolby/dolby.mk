#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DOLBY_PREBUILT_PATH := device/xiaomi/flame/dolby/proprietary

PRODUCT_SOONG_NAMESPACES += \
    device/xiaomi/flame/dolby

PRODUCT_COPY_FILES += \
    $(DOLBY_PREBUILT_PATH)/vendor/etc/dolby/dax-default.xml:$(TARGET_COPY_OUT_VENDOR)/etc/dolby/dax-default.xml \
    $(DOLBY_PREBUILT_PATH)/vendor/etc/dolby/dax-default-spatializer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/dolby/dax-default-spatializer.xml \
    $(DOLBY_PREBUILT_PATH)/vendor/etc/init/dms-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/dms-service.rc \
    $(DOLBY_PREBUILT_PATH)/vendor/etc/init/vendor.dolby.media.c2-default-service-dax.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/vendor.dolby.media.c2-default-service-dax.rc \
    $(DOLBY_PREBUILT_PATH)/vendor/etc/media_codecs_dolby_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_dolby_audio.xml

PRODUCT_PACKAGES += \
    dms-service.xml \
    libaudio_aidl_conversion_common_ndk_prebuilt \
    libaudioeffecthal.qti.dolby \
    libcodec2_soft_ac4dec \
    libcodec2_soft_ddpdec \
    libcodec2_store_dolby \
    libdapparamstorage \
    libdeccfg \
    libdlbdsservice \
    libdlbpreg \
    libdlbvolaidl \
    libdmshal \
    libhwdapaidl \
    libswgamedapaidl \
    vendor.dolby.dms-V1-ndk \
    vendor.dolby.dms.service \
    vendor.dolby.hardware.dms@2.0 \
    vendor.dolby.media.c2-default-service-dax \
    vendor.dolby.media.c2-default-service-dax.xml
