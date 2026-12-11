#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common AOSP configurations
$(call inherit-product, build/make/target/product/full_base_telephony.mk)

# This product is 64-bit only. Select init.zygote64.rc instead of the
# 64/32-bit zygote script, which would try to start a missing app_process32.
ZYGOTE_FORCE_64 := true
$(call inherit-product, build/make/target/product/core_64_bit.mk)

# Inherit device-specific configurations
$(call inherit-product, device/xiaomi/fuxi/device.mk)

# Skip MatLog
TARGET_DISABLE_MATLOG := true

# CrDroid faceunlock support
TARGET_FACE_UNLOCK_SUPPORTED := true

# SoC identity used by Build.SOC_MANUFACTURER (e.g. Device RKP / TrickyStore)
PRODUCT_VENDOR_PROPERTIES += \
    ro.soc.manufacturer=Qualcomm

# Inherit crDroid configurations
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Remove unwanted packages. RemovePackages uses LOCAL_OVERRIDES_MODULES,
# which is applied while expanding the product module list, before the
# modules are built. This is not an install-time deletion: the listed
# packages never enter the build graph.
PRODUCT_PACKAGES += \
    RemovePackages

-include vendor/lineage-priv/keys/keys.mk

PRODUCT_DEVICE := fuxi
PRODUCT_NAME := lineage_fuxi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2211133C
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

BUILD_FINGERPRINT := Xiaomi/fuxi/fuxi:16/BP2A.250605.031.A3/OS3.0.310.0.WMCCNXM:user/release-keys

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="fuxi-user 16 BP2A.250605.031.A3 OS3.0.310.0.WMCCNXM release-keys" \
    BuildFingerprint=Xiaomi/fuxi/fuxi:16/BP2A.250605.031.A3/OS3.0.310.0.WMCCNXM:user/release-keys \
    DeviceName=fuxi \
    DeviceProduct=fuxi
