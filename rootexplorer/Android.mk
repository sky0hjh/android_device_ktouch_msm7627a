# Root Explorer 3.3.5 is a proprietary, already-signed APK. Keep its original
# signature and preoptimize its dex against this product's boot classpath.
LOCAL_PATH := $(call my-dir)

ROOT_EXPLORER_SRC := $(LOCAL_PATH)/RootExplorer.apk
ROOT_EXPLORER_INSTALLED := $(TARGET_OUT_APPS)/RootExplorer.apk
ROOT_EXPLORER_ODEX := $(TARGET_OUT_APPS)/RootExplorer.odex
ROOT_EXPLORER_STAMP := $(PRODUCT_OUT)/obj/RootExplorer_preopt.stamp

.PHONY: rootexplorer-force
rootexplorer-force:

# Refresh both installed files together so the odex can never outlive its APK.
$(ROOT_EXPLORER_STAMP): rootexplorer-force $(ROOT_EXPLORER_SRC) $(DEXPREOPT) $(DEXOPT) $(DEXPREOPT_BOOT_ODEXS)
	@echo "Preoptimize Root Explorer 3.3.5"
	$(hide) rm -f $(ROOT_EXPLORER_INSTALLED) $(ROOT_EXPLORER_ODEX) $(ROOT_EXPLORER_STAMP)
	$(hide) mkdir -p $(TARGET_OUT_APPS)
	$(hide) $(ACP) -fp $(ROOT_EXPLORER_SRC) $(ROOT_EXPLORER_INSTALLED)
	$(call dexpreopt-one-file,$(ROOT_EXPLORER_INSTALLED),$(ROOT_EXPLORER_ODEX))
	$(call dexpreopt-remove-classes.dex,$(ROOT_EXPLORER_INSTALLED))
	$(hide) touch $(ROOT_EXPLORER_STAMP)

$(ROOT_EXPLORER_INSTALLED): $(ROOT_EXPLORER_STAMP)
$(ROOT_EXPLORER_ODEX): $(ROOT_EXPLORER_STAMP)

ALL_DEFAULT_INSTALLED_MODULES += $(ROOT_EXPLORER_INSTALLED) $(ROOT_EXPLORER_ODEX)
