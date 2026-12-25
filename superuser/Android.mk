# CM's common config copies the already-signed Superuser 3.2 APK into the
# product. Preoptimize that exact final APK, not packages/apps/Superuser's
# separately built APK, so /system/app/Superuser.odex passes PackageManager's
# dependency/checksum verification on every boot.
LOCAL_PATH := $(call my-dir)

SUPERUSER_SRC := $(LOCAL_PATH)/../../../../vendor/cm/prebuilt/common/apps/Superuser.apk
SUPERUSER_APK := $(TARGET_OUT_APPS)/Superuser.apk
SUPERUSER_ODEX := $(TARGET_OUT_APPS)/Superuser.odex
SUPERUSER_STAMP := $(PRODUCT_OUT)/obj/Superuser_preopt.stamp

.PHONY: superuser-preopt-force
superuser-preopt-force:

$(SUPERUSER_STAMP): superuser-preopt-force $(SUPERUSER_SRC) $(DEXPREOPT) $(DEXOPT) $(DEXPREOPT_BOOT_ODEXS)
	@echo "Preoptimize prebuilt Superuser 3.2"
	$(hide) rm -f $(SUPERUSER_APK) $(SUPERUSER_ODEX) $(SUPERUSER_STAMP)
	$(hide) mkdir -p $(TARGET_OUT_APPS)
	$(hide) $(ACP) -fp $(SUPERUSER_SRC) $(SUPERUSER_APK)
	$(call dexpreopt-one-file,$(SUPERUSER_APK),$(SUPERUSER_ODEX))
	$(call dexpreopt-remove-classes.dex,$(SUPERUSER_APK))
	$(hide) touch $(SUPERUSER_STAMP)

$(SUPERUSER_APK): $(SUPERUSER_STAMP)
$(SUPERUSER_ODEX): $(SUPERUSER_STAMP)

ALL_DEFAULT_INSTALLED_MODULES += $(SUPERUSER_APK) $(SUPERUSER_ODEX)
