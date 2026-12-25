# Copyright (C) 2012 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

#
# This file is the build configuration for a full Android
# build for toro hardware. This cleanly combines a set of
# device-specific aspects (drivers) with a device-agnostic
# product configuration (apps). Except for a few implementation
# details, it only fundamentally contains two inherit-product
# lines, full and toro, hence its name.
#

# Inherit from those products. Most specific first.

# Visible during product inheritance (BoardConfig is not read in this phase).
W619_SLIM_APPS := true
W619_PREBUILT_SUPERUSER := true

$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

$(call inherit-product, device/ktouch/msm7627a/device.mk)

# W619 needs its absolute ctrl_interface; override generic wpa template last.
PRODUCT_COPY_FILES := $(filter-out %:system/etc/wifi/wpa_supplicant.conf,$(PRODUCT_COPY_FILES))
PRODUCT_COPY_FILES += device/ktouch/msm7627a/configs/wpa_supplicant.conf:system/etc/wifi/wpa_supplicant.conf

# Final product-level slim filter (runs after every inheritance).
PRODUCT_PACKAGES := $(filter-out VideoEditor QuickSearchBox VoiceDialer Email SpeechRecorder Torch Exchange PicoTts,$(PRODUCT_PACKAGES))

# Set those variables here to overwrite the inherited values.
PRODUCT_NAME := msm7627a
PRODUCT_DEVICE := msm7627a
PRODUCT_BRAND := qcom
PRODUCT_MANUFACTURER := K-Touch
PRODUCT_MODEL := K-Touch W619
