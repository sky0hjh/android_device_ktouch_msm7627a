#
# BoardConfig.mk for K-Touch W619 (MSM7627A / NAND YAFFS2)
#


# --- 1. CPU 与架构配置 (MSM7627A / Adreno 200) ---
TARGET_BOARD_PLATFORM := msm7x27a
TARGET_BOARD_PLATFORM_GPU := qcom-adreno200

TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_SMP := true

TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon

ARCH_ARM_HAVE_TLS_REGISTER := true

BOARD_USES_QCOM_HARDWARE := true
BOARD_ADRENO_DECIDE_TEXTURE_TARGET := true
COMMON_GLOBAL_CFLAGS += -DQCOM_HARDWARE -DQCOM_ICS_DECODER
COMMON_GLOBAL_CPPFLAGS += -DQCOM_HARDWARE -DQCOM_ICS_DECODER

TARGET_GLOBAL_CFLAGS += -mfpu=neon -mfloat-abi=softfp
TARGET_GLOBAL_CPPFLAGS += -mfpu=neon -mfloat-abi=softfp

# 高通 Bionic / Cortex 编译优化
TARGET_CORTEX_CACHE_LINE_32 := true
TARGET_USE_SPARROW_BIONIC_OPTIMIZATION := true
TARGET_AVOID_DRAW_TEXTURE_EXTENSION := true
TARGET_USES_16BPPSURFACE_FOR_OPAQUE := true

# --- 2. 机型断言与代号配置 ---
TARGET_BOOTLOADER_BOARD_NAME := msm7627a
TARGET_OTA_ASSERT_DEVICE := w619,K-Touch_W619,W619,msm7627a,cm_msm7627a

TARGET_SPECIFIC_HEADER_PATH := device/ktouch/msm7627a/include

# --- 3. 硬件 HAL 配置 ---
TARGET_PROVIDES_LIBAUDIO := false
TARGET_PROVIDES_LIBLIGHTS := true
BOARD_NEEDS_MEMORYHEAPPMEM := true
BOARD_USES_GENERIC_AUDIO := false
BOARD_USES_QCOM_AUDIO_RESET := true
BOARD_USES_AUDIO_LEGACY := false
COMMON_GLOBAL_CFLAGS += -DUSES_AUDIO_LEGACY

# GPS (高通定位模块)
BOARD_USES_QCOM_GPS := true
BOARD_VENDOR_QCOM_GPS_LOC_API_AMSS_VERSION := 50000

# 图形渲染 (Adreno 200 / MDP)
USE_OPENGL_RENDERER := true
COMMON_GLOBAL_CFLAGS += -DREFRESH_RATE=60
BOARD_ADRENO_DECIDE_TEXTURE_TARGET := true
BOARD_AVOID_DRAW_TEXTURE_EXTENSION := true
TARGET_GRALLOC_USES_ASHMEM := true

# Wi-Fi
BOARD_WLAN_DEVICE := bcmdhd
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_bcmdhd
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_bcmdhd
WIFI_DRIVER_FW_PATH_AP := "/system/etc/firmware/fw_bcmdhd.bin"
WIFI_DRIVER_FW_PATH_STA := "/system/etc/firmware/fw_bcmdhd.bin"
WIFI_DRIVER_FW_PATH_P2P := "/system/etc/firmware/fw_bcmdhd_p2p.bin"
WIFI_DRIVER_FW_PATH_PARAM := "/sys/module/bcmdhd/parameters/firmware_path"
WIFI_DRIVER_MODULE_PATH := "/system/lib/modules/bcmdhd.ko"
WIFI_DRIVER_MODULE_NAME := "bcmdhd"

# --- Bluetooth (Broadcom) ---
BOARD_HAVE_BLUETOOTH := true
BOARD_HAVE_BLUETOOTH_BCM := true

# USB 挂载与外设
TARGET_USE_CUSTOM_LUN_FILE_PATH := /sys/class/android_usb/android0/f_mass_storage/lun%d/file
BOARD_UMS_LUNFILE := /sys/class/android_usb/android0/f_mass_storage/lun%d/file

# --- 4. 内核与启动镜像 (基于官方 boot.img 参数) ---
BOARD_KERNEL_CMDLINE := androidboot.hardware=qcom loglevel=1
BOARD_KERNEL_BASE := 0x00200000
BOARD_PAGE_SIZE := 2048

# build/core/tasks/kernel.mk auto-detects kernel/<vendor>/<device> as source.
# The exact W619 source is unavailable, so force its prebuilt branch even though
# this repository stores the binary at that conventional path.
TARGET_KERNEL_SOURCE := kernel/ktouch/msm7627a/.no-kernel-source
TARGET_PREBUILT_KERNEL := kernel/ktouch/msm7627a/zImage

# --- 5. NAND & YAFFS2 分区精准配置 (基于真实 cat /proc/mtd) ---
TARGET_USERIMAGES_USE_EXT4 := false

# Preoptimize framework and system APKs for Dalvik even in eng builds.
# Slimmed W619 system leaves enough NAND headroom for the generated odex files.
WITH_DEXPREOPT := true

BOARD_BOOTIMAGE_PARTITION_SIZE := 0x00A00000      # 10 MB
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 0x00A00000   # 10 MiB, matches mtd6
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 0x0D000000     # 208 MB
BOARD_USERDATAIMAGE_PARTITION_SIZE := 0x08FC0000   # 143.75 MB
BOARD_FLASH_BLOCK_SIZE := 0x00020000               # 128 KB (根据 erasesize 00020000 设定)

# 分区节点绑定
BOARD_DATA_DEVICE := userdata
BOARD_SYSTEM_DEVICE := system
BOARD_CACHE_DEVICE := cache

# --- 6. Recovery 属性 ---
TARGET_RECOVERY_PIXEL_FORMAT := RGB_565
# The 7k_handset power key reports raw KEY_POWER (116). CWM's stock mapping
# refuses to confirm with it on the root menu; W619 uses volume keys to move
# and power to confirm.
BOARD_CUSTOM_RECOVERY_KEYMAPPING := ../../device/ktouch/msm7627a/recovery/recovery-keys.c

# Keep the complete CWM utility set. The raw static binaries do not fit beside
# the kernel in mtd6, so the device recovery overlay installs LZMA-packed
# copies with transparent on-demand wrappers. Skip only their raw packages.
BOARD_RECOVERY_OMIT_EXTRA_TOOLS := true

# Device-specific OTA hook: package the touch splash and flash mtd4.
TARGET_RELEASETOOLS_EXTENSIONS := device/ktouch/msm7627a

# Exclude only requested APKs; shared libraries remain available.
W619_SLIM_APPS := true

# Keep the shipped CM Superuser 3.2 APK; its matching odex is generated from
# that exact prebuilt in device/ktouch/msm7627a/superuser/Android.mk.
W619_PREBUILT_SUPERUSER := true
