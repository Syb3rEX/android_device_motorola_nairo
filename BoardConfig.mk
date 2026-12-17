#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm7250-common
include device/motorola/sm7250-common/BoardConfigCommon.mk

DEVICE_PATH := device/motorola/nairo

# Display
TARGET_SCREEN_DENSITY := 420

# DTB: only nairo's, so ABL can't pick another board's DTB with the same msm-id
TARGET_KERNEL_DTB := qcom/sm7250-motorola-nairo.dtb
TARGET_DTB_LIST_WILDCARD := qcom/sm7250-motorola-nairo

# DTBO: ABL aborts the boot when its overlay doesn't apply; the mainline DT
# carries a sink for the overlays of this LineageOS dtbo
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img

# Kernel modules loaded at boot. mmi_info has to be in SMEM before the
# modem boots.
BOARD_VENDOR_KERNEL_MODULES_LOAD := \
    mmi_info \
    aw8695 \
    gpi \
    i2c-qcom-geni \
    spi-geni-qcom \
    nt36xxx_spi \
    thermal-generic-adc \
    qcom_qg \
    qcom_smbx \
    qcom_pmic_tcpm \
    leds-qcom-flash \
    videocc-sm7250 \
    qcom-iris \
    camcc-sm7250 \
    i2c-qcom-cci \
    i2c-mux-gpio \
    wl2864c-regulator \
    dw9767 \
    s5kgm1 \
    s5k4h7 \
    ov16a1q \
    qcom-camss \
    qcom-refgen-regulator \
    qcom-lcdb-regulator \
    panel-novatek-nt36672c \
    msm \
    pinctrl-sm6350-lpass-lpi \
    snd-soc-lpass-va-macro \
    snd-soc-lpass-rx-macro \
    snd-soc-lpass-tx-macro \
    soundwire-qcom \
    snd-soc-wcd938x \
    snd-soc-wcd938x-sdw \
    snd-soc-aw882xx \
    apr \
    q6core \
    q6afe-clocks \
    q6afe-dai \
    q6asm-dai \
    q6routing \
    q6mvm \
    q6cvs \
    q6cvp \
    q6voice \
    q6voice-dai \
    snd-soc-sm8250

# Partitions
BOARD_DTBOIMG_PARTITION_SIZE := 4194304
BOARD_SUPER_PARTITION_SIZE := 9730785280
BOARD_MOTO_DYNAMIC_PARTITIONS_SIZE := 4861198336 # (BOARD_SUPER_PARTITION_SIZE / 2) - 4MB

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop

# Security
VENDOR_SECURITY_PATCH := 2022-09-01
