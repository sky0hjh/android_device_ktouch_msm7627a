$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)


$(call inherit-product, vendor/ktouch/msm7627a/msm7627-vendor.mk)


DEVICE_PACKAGE_OVERLAYS += device/ktouch/msm7627a/overlay

BUILD_QEMU := false

PRODUCT_AAPT_CONFIG := normal mdpi
PRODUCT_AAPT_PREF_CONFIG := mdpi

# Video
PRODUCT_PACKAGES += \
    libstagefrighthw \
    libmm-omxcore \
    libOmxCore

# Graphics
PRODUCT_PACKAGES += \
    copybit.msm7x27a \
    gralloc.msm7x27a \
    hwcomposer.msm7x27a \
    libtilerenderer \
    libQcomUI

# Audio
PRODUCT_PACKAGES += \
    audio.primary.msm7x27a \
    audio_policy.msm7x27a \
    audio.a2dp.default \
    libaudioutils

# Other Packages
PRODUCT_PACKAGES += \
    dexpreopt \
    setup_fs \
    Torch \
    com.android.future.usb.accessory 

# Init
PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/ramdisk/init.qcom.rc:root/init.qcom.rc \
    device/ktouch/msm7627a/ramdisk/ueventd.rc:root/ueventd.rc \
    device/ktouch/msm7627a/ramdisk/init.qcom.usb.rc:root/init.qcom.usb.rc \
    device/ktouch/msm7627a/ramdisk/init.qcom.sh:root/init.qcom.sh \
    device/ktouch/msm7627a/ramdisk/init.qcom.class_main.sh:root/init.qcom.class_main.sh \
    device/ktouch/msm7627a/ramdisk/init.qcom.usb.sh:root/init.qcom.usb.sh \

# WIFI FW
PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/prebuilt/fw_bcmdhd.bin:system/etc/firmware/fw_bcmdhd.bin \
    device/ktouch/msm7627a/prebuilt/fw_bcmdhd_apsta.bin:system/etc/firmware/fw_bcmdhd_apsta.bin \
    device/ktouch/msm7627a/prebuilt/fw_bcmdhd_p2p.bin:system/etc/firmware/fw_bcmdhd_p2p.bin \
    device/ktouch/msm7627a/configs/nvram.txt:system/etc/firmware/nvram.txt \
    device/ktouch/msm7627a/configs/dhcpcd.conf:system/etc/dhcpcd/dhcpcd.conf \
    device/ktouch/msm7627a/configs/wpa_supplicant.conf:system/etc/wifi/wpa_supplicant.conf

# BT FW
PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/prebuilt/brcm_bt.hcd:system/etc/firmware/brcm_bt.hcd \
    device/ktouch/msm7627a/configs/init.qcom.bt.sh:system/etc/init.qcom.bt.sh

# Adreno 200 Microcode FW
PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/prebuilt/yamato_pfp.fw:system/etc/firmware/yamato_pfp.fw \
    device/ktouch/msm7627a/prebuilt/yamato_pm4.fw:system/etc/firmware/yamato_pm4.fw
#CNE
PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/configs/etc/cneapiclient.xml:system/etc/permissions/cneapiclient.xml

# W619 runtime storage fixes
PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/configs/init.d/01dalvik-cache:system/etc/init.d/01dalvik-cache \
    device/ktouch/msm7627a/configs/init.d/95mount_sdcard:system/etc/init.d/95mount_sdcard

PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/configs/AudioFilter.csv:system/etc/AudioFilter.csv \
    device/ktouch/msm7627a/configs/media_profiles.xml:system/etc/media_profiles.xml \
    device/ktouch/msm7627a/configs/vold.fstab:system/etc/vold.fstab

PRODUCT_COPY_FILES += \
    device/ktouch/msm7627a/idc/qwerty.idc:system/usr/idc/qwerty.idc \
    device/ktouch/msm7627a/idc/qwerty2.idc:system/usr/idc/qwerty2.idc \
    device/ktouch/msm7627a/keychars/7x27a_kp.kcm:system/usr/keychars/7x27a_kp.kcm \
    device/ktouch/msm7627a/keylayout/7x27a_kp.kl:system/usr/keylayout/7x27a_kp.kl \
    device/ktouch/msm7627a/keylayout/7k_handset.kl:system/usr/keylayout/7k_handset.kl \
    device/ktouch/msm7627a/keylayout/AVRCP.kl:system/usr/keylayout/AVRCP.kl \
    device/ktouch/msm7627a/keylayout/Generic.kl:system/usr/keylayout/Generic.kl \
    device/ktouch/msm7627a/keylayout/surf_keypad.kl:system/usr/keylayout/surf_keypad.kl

# Install the features available on this device.
PRODUCT_COPY_FILES += \
    frameworks/base/data/etc/android.hardware.camera.xml:system/etc/permissions/android.hardware.camera.xml \
    frameworks/base/data/etc/android.hardware.location.gps.xml:system/etc/permissions/android.hardware.location.gps.xml \
    frameworks/base/data/etc/android.hardware.sensor.light.xml:system/etc/permissions/android.hardware.sensor.light.xml \
    frameworks/base/data/etc/android.hardware.sensor.proximity.xml:system/etc/permissions/android.hardware.sensor.proximity.xml \
    frameworks/base/data/etc/android.hardware.telephony.cdma.xml:system/etc/permissions/android.hardware.telephony.cdma.xml \
    frameworks/base/data/etc/android.hardware.telephony.gsm.xml:system/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/base/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/base/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/base/data/etc/android.hardware.usb.host.xml:system/etc/permissions/android.hardware.usb.host.xml \
    frameworks/base/data/etc/android.hardware.wifi.direct.xml:system/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/base/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/base/data/etc/android.software.sip.voip.xml:system/etc/permissions/android.software.sip.voip.xml \
    frameworks/base/data/etc/platform.xml:system/etc/permissions/platform.xml \
    frameworks/base/data/etc/handheld_core_hardware.xml:system/etc/permissions/handheld_core_hardware.xml \
    device/ktouch/msm7627a/configs/etc/android.software.live_wallpaper.xml:system/etc/permissions/android.software.live_wallpaper.xml \
    device/ktouch/msm7627a/configs/etc/com.android.location.provider.xml:system/etc/permissions/com.android.location.provider.xml \
    device/ktouch/msm7627a/configs/etc/com.qualcomm.location.vzw_library.xml:system/etc/permissions/com.qualcomm.location.vzw_library.xml \
    device/ktouch/msm7627a/configs/etc/qcnvitems.xml:system/etc/permissions/qcnvitems.xml \
    device/ktouch/msm7627a/configs/etc/qcrilhook.xml:system/etc/permissions/qcrilhook.xml

PRODUCT_TAGS += dalvik.gc.type-precise

$(call inherit-product, build/target/product/full.mk)

# W619 slim image: remove requested apps after all product inheritance.
PRODUCT_PACKAGES := $(filter-out VideoEditor QuickSearchBox VoiceDialer Email SpeechRecorder Torch Exchange PicoTts,$(PRODUCT_PACKAGES))

PRODUCT_NAME := K-Touch_W619
PRODUCT_DEVICE := msm7627a
PRODUCT_BRAND := K-Touch
