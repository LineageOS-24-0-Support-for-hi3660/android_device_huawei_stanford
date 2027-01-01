#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/huawei/stanford

# Inherit from hi3660-common
include device/huawei/hi3660-common/BoardConfigCommon.mk

# Display
TARGET_SCREEN_DENSITY := 420

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Userdata and on-device F2FS tools (including recovery).
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
$(call soong_config_set_bool,f2fs_tools,huawei_emui9,true)

# BCM43455 selects the AP role from the firmware name. Restore STA firmware
# explicitly on the way back, as the driver remembers the last override.
WIFI_DRIVER_FW_PATH_PARAM := "/sys/module/bcmdhd/parameters/firmware_path"
WIFI_DRIVER_FW_PATH_STA := "/vendor/firmware/fw_bcm43455_hw.bin"
WIFI_DRIVER_FW_PATH_AP := "/vendor/firmware/fw_bcm43455_apsta_hw.bin"

# Inherit the proprietary files
include vendor/huawei/stanford/BoardConfigVendor.mk
