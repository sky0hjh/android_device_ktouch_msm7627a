LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

ALL_PREBUILT += $(INSTALLED_KERNEL_TARGET)

# include the non-open-source counterpart to this file
-include vendor/ktouch/msm7627a/BoardConfigVendor.mk

# Carry the touch splash in target-files so the OTA hook can flash it.
$(call add-radio-file,prebuilt/splash_touch.img)
