#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common AOSP configurations
$(call inherit-product, build/make/target/product/full_base_telephony.mk)
$(call inherit-product, build/make/target/product/core_64_bit_only.mk)

# Inherit device-specific configurations
$(call inherit-product, device/xiaomi/fuxi/device.mk)

# Bootanimation resolution (used by vendor/custom/config/common.mk)
TARGET_SCREEN_WIDTH := 1080

# Inherit PixelOS configurations
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

PRODUCT_DEVICE := fuxi
PRODUCT_NAME := custom_fuxi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2211133C
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# SoC identity used by Build.SOC_MANUFACTURER
PRODUCT_VENDOR_PROPERTIES += \
    ro.soc.manufacturer=Qualcomm

BUILD_FINGERPRINT := Xiaomi/fuxi/fuxi:16/BP2A.250605.031.A3/OS3.0.310.0.WMCCNXM:user/release-keys

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 16 BP2A.250605.031.A3 OS3.0.310.0.WMCCNXM release-keys" \
    BuildFingerprint=Xiaomi/fuxi/fuxi:16/BP2A.250605.031.A3/OS3.0.310.0.WMCCNXM:user/release-keys \
    BuildSystemFingerprint=Xiaomi/missi/missi:16/BP2A.250605.031.A3/OS3.0.310.0.WMCCNXM:user/release-keys \
    DeviceName=fuxi \
    DeviceProduct=fuxi
