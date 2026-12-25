# Specify phone tech before including full_phone
$(call inherit-product, vendor/cm/config/gsm.mk)

# Release name
PRODUCT_RELEASE_NAME := W619

# Inherit some common CM stuff.
$(call inherit-product, vendor/cm/config/common_full_phone.mk)

# Inherit device configuration
$(call inherit-product, device/ktouch/msm7627a/cm_msm7627a.mk)

# Static W619 boot animation; only system/media/bootanimation.zip is replaced.
TARGET_BOOTANIMATION_NAME := w619-touch

# Make Simplified Chinese the first/default product locale while keeping all
# other translations inherited from languages_full.mk available.
PRODUCT_LOCALES := zh_CN $(filter-out zh_CN,$(PRODUCT_LOCALES))

# Device naming
PRODUCT_NAME := cm_msm7627a
PRODUCT_DEVICE := msm7627a
PRODUCT_BRAND := qcom
PRODUCT_MODEL := K-Touch W619
PRODUCT_MANUFACTURER := K-Touch

# Set build fingerprint / ID / Product Name ect.
PRODUCT_BUILD_PROP_OVERRIDES += PRODUCT_NAME=W619 BUILD_FINGERPRINT=Hqcom/msm7627a/msm7627a:4.0.4/IMM76I/TBW591352_8376_V0804:user/release-keys PRIVATE_BUILD_DESC="msm7627a-user 4.0.4 TBW591352_8376_V0804 release-keys" BUILD_NUMBER=TBW591352_8376_V0804





