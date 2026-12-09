#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm7250-common
$(call inherit-product, device/motorola/sm7250-common/common.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_PACKAGES += \
    AvoidAppsInCutoutOverlay \
    NoCutoutOverlay

# SKU specific RROs
PRODUCT_PACKAGES += \
    LineageSystemUIXT2075_3

# ADB: trust the bring-up PC (debuggable builds only), the screen can't
# show the authorization dialog yet
PRODUCT_ADB_KEYS := $(LOCAL_PATH)/ml/adb_keys

# Touchscreen firmware (stock), under the name the mainline driver asks for
PRODUCT_COPY_FILES += \
    vendor/motorola/nairo/proprietary/vendor/firmware/novatek_ts_fw.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/novatek/nt36672c-tianma.bin \
    vendor/motorola/nairo/proprietary/vendor/firmware/aw882xx_spk_reg.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/aw882xx_spk_reg.bin

# Audio: stock mixer paths converted to the mainline card
# (sm7250-common ml/audio/tools)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/ml/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

# Stock firmware on the modem partition (GPU zap shader, ADSP, CDSP, modem)
PRODUCT_PACKAGES += \
    firmware_nairo_image_symlink

# Init
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/ml/init.nairo.ml.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.nairo.ml.rc

# Sensors: the stock Qualcomm sub-HAL and its sensor configs. Only
# sensors.ssc.so for now: stock's sensors.moto.so (SAR, Moto gestures) reads
# a downstream sysfs class (/sys/class/sensors) mainline doesn't have.
PRODUCT_PACKAGES += \
    sensors.ssc

# As stock (vendor.prop, not built for ml)
PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.sensors.allow_non_default_discovery=true \
    ro.vendor.sensors.glance_approach=false \
    ro.vendor.sensors.mot_ltv=true

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/ml/sensors/hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/hals.conf \
    $(call find-copy-subdir-files,*.json,vendor/motorola/nairo/proprietary/vendor/etc/sensors/config,$(TARGET_COPY_OUT_VENDOR)/etc/sensors/config) \
    vendor/motorola/nairo/proprietary/vendor/etc/sensors/sns_reg_config:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/sns_reg_config

# Wi-Fi board data per region (ml/wifi/README)
PRODUCT_COPY_FILES += \
    vendor/motorola/nairo/proprietary/vendor/firmware/ath10k/WCN3990/hw1.0/board-2-ipa.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/ath10k/WCN3990/hw1.0/board-2.bin \
    vendor/motorola/nairo/proprietary/vendor/firmware/ath10k/WCN3990/hw1.0/board-2-ipae.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/ath10k/WCN3990/hw1.0/board-2-ipae.bin

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    vendor/motorola/nairo
