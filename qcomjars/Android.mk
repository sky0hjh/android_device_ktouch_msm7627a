# Qualcomm ships these framework helper JARs as proprietary prebuilts copied via
# PRODUCT_COPY_FILES. The normal CM dexpreopt pass does not process raw copies,
# so Dalvik has to build their cache under /data on first boot. Generate a
# matched JAR+odex pair against this product's boot classpath and strip the
# final JAR exactly like compiled Java libraries.
LOCAL_PATH := $(call my-dir)

QCOM_VENDOR_JARS := \
    cneapiclient.jar \
    qcnvitems.jar \
    qcrilhook.jar \
    com.qualcomm.location.vzw_library.jar
QCOM_ALL_JARS := $(QCOM_VENDOR_JARS) com.quicinc.cne.jar
QCOM_OUT_DIR := $(TARGET_OUT)/framework
QCOM_INSTALLED_JARS := $(addprefix $(QCOM_OUT_DIR)/,$(QCOM_ALL_JARS))
QCOM_INSTALLED_ODEX := $(patsubst %.jar,%.odex,$(QCOM_INSTALLED_JARS))
QCOM_STAMP := $(PRODUCT_OUT)/obj/qcom_framework_preopt.stamp

.PHONY: qcom-framework-preopt-force
qcom-framework-preopt-force:

$(QCOM_STAMP): qcom-framework-preopt-force $(DEXPREOPT) $(DEXOPT) $(DEXPREOPT_BOOT_ODEXS) \
		$(addprefix vendor/ktouch/msm7627a/proprietary/framework/,$(QCOM_VENDOR_JARS)) \
		device/ktouch/msm7627a/prebuilt/com.quicinc.cne.jar
	@echo "Preoptimize Qualcomm framework prebuilt JARs"
	$(hide) rm -f $(QCOM_INSTALLED_JARS) $(QCOM_INSTALLED_ODEX) $(QCOM_STAMP)
	$(hide) mkdir -p $(QCOM_OUT_DIR)
	$(foreach j,$(QCOM_VENDOR_JARS),$(ACP) -fp vendor/ktouch/msm7627a/proprietary/framework/$(j) $(QCOM_OUT_DIR)/$(j) &&) \
		$(ACP) -fp device/ktouch/msm7627a/prebuilt/com.quicinc.cne.jar $(QCOM_OUT_DIR)/com.quicinc.cne.jar
	$(call dexpreopt-one-file,$(QCOM_OUT_DIR)/cneapiclient.jar,$(QCOM_OUT_DIR)/cneapiclient.odex)
	$(call dexpreopt-one-file,$(QCOM_OUT_DIR)/qcnvitems.jar,$(QCOM_OUT_DIR)/qcnvitems.odex)
	$(call dexpreopt-one-file,$(QCOM_OUT_DIR)/qcrilhook.jar,$(QCOM_OUT_DIR)/qcrilhook.odex)
	$(call dexpreopt-one-file,$(QCOM_OUT_DIR)/com.qualcomm.location.vzw_library.jar,$(QCOM_OUT_DIR)/com.qualcomm.location.vzw_library.odex)
	$(call dexpreopt-one-file,$(QCOM_OUT_DIR)/com.quicinc.cne.jar,$(QCOM_OUT_DIR)/com.quicinc.cne.odex)
	$(call dexpreopt-remove-classes.dex,$(QCOM_OUT_DIR)/cneapiclient.jar)
	$(call dexpreopt-remove-classes.dex,$(QCOM_OUT_DIR)/qcnvitems.jar)
	$(call dexpreopt-remove-classes.dex,$(QCOM_OUT_DIR)/qcrilhook.jar)
	$(call dexpreopt-remove-classes.dex,$(QCOM_OUT_DIR)/com.qualcomm.location.vzw_library.jar)
	$(call dexpreopt-remove-classes.dex,$(QCOM_OUT_DIR)/com.quicinc.cne.jar)
	$(hide) touch $(QCOM_STAMP)

$(QCOM_INSTALLED_JARS) $(QCOM_INSTALLED_ODEX): $(QCOM_STAMP)

ALL_DEFAULT_INSTALLED_MODULES += $(QCOM_INSTALLED_JARS) $(QCOM_INSTALLED_ODEX)
