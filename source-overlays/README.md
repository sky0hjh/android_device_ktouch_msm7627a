# W619 CM9 source overlays

`device/ktouch/msm7627a/source-overlays/` holds every change that must be
applied on top of the pinned CM9 source checkout for K-Touch W619. Keeping the
payload under the device tree makes the device repository self-contained; the
CM9 source repositories themselves remain clean at their pinned `HEAD` commits.

```sh
device/ktouch/msm7627a/source-overlays/apply.sh
# build while applied
device/ktouch/msm7627a/source-overlays/revert.sh
```

`apply.sh` checks and applies the binary-safe patches, then replaces generated
configuration data wholesale where a diff would be fragile. `revert.sh`
restores every touched CM repository to `HEAD` and removes the untracked
overlays. Both scripts locate the CM9 root automatically relative to their own
directory; an explicit alternate tree path can still be passed as argument one.
No signing keys are stored here. Nothing in this directory is compiled directly
by the Android build system; apply the overlays before building and revert
them afterward.

## Retained changes and reasons

| Component | Change | Why it is required |
| --- | --- | --- |
| `bionic/libc/zoneinfo` | IANA 2026f fat TZif data | Correct current timezone/DST rules; old bionic needs the 32-bit fat block |
| `bootable/recovery` | Key/back/advanced menu, root recovery ADB, compact images, omit raw tool copies | Makes power-key confirm, fastboot/poweroff, back navigation and ADB usable within the real 10 MiB recovery partition |
| `build/core/Makefile` | `ro.debuggable=1` only in recovery `default.prop` | Keeps installed user system non-debuggable while recovery adbd runs as root |
| `dalvik/vm/native` | Unconditional `<sys/resource.h>` | Existing include is guarded to GCC 4.7 only; newer host compilers otherwise lack `struct rlimit`/`setrlimit` |
| `development`, seven CM apps, `external/svox`, video packages | `W619_SLIM_APPS` build gates | Prior tests showed a late product `filter-out` does not remove inherited modules; this removes Dev Tools, unwanted APKs, Pico TTS libraries/language data and sample videos |
| `external/e2fsprogs` | Skip duplicate static recovery tool targets | The device recovery overlay supplies the same tools compressed; normal target/host tools remain |
| `external/busybox` | Reduced applet config plus generated headers | Fits recovery while retaining shell, tar, gzip, awk, filesystem and Nandroid commands |
| `external/zlib` | 1.3.1 sources and Android.mk | Requested current zlib; old private ARM assembly/hash files do not belong to this release |
| `frameworks/base` GUI | `libQcomUI` dependency and `decideTextureTarget` | Adreno 200/MSM7x27A rendering path |
| `frameworks/base` SettingsProvider | Default `light_decrease=1` for msm7627a | ISL29028 reports coarse brightness levels and otherwise cannot step down |
| `frameworks/base` telephony | Qualcomm subscription-mode/primary-USIM startup | Vendor RIL reports the card before a GSM/USIM application is selected; needed for single physical SIM startup |
| `hardware/libhardware_legacy/wifi.c` | Absolute writable supplicant control directory | W619 HAL and persisted Wi-Fi configuration use `/data/system/wpa_supplicant` |
| `libcore/.../cacerts` | Replaced CA set | Current trusted root bundle, verified with 113 certificates in the image |
| `system/core/rootdir/init.rc` | W619 sdcard environment/mount point, `/persist` mount, suppress stock duplicate `rild` | Only device-specific startup changes; vendor eMMC and touch-event template blocks were removed |
| `system/su` | `optional` tag, default root access 3, allow CM Superuser on user builds | User build must retain interactive Superuser authorization and usable `su` |
| `packages/apps/Superuser` | Skip source APK when prebuilt path is selected | Prevents a stale odex built from a different APK; fixes repeated boot-time dexopt |
| `vendor/cm` | Slim omission of RomManager/Terminal; avoid overwriting preoptimized Superuser; custom boot animation overlay | Space, correct APK/odex pairing and user-selected touch boot animation |
| `vendor/qcom/opensource/omx/mm-core` | Name `QOMX_INDEXTIMESTAMPREORDER` typedef | Required for `omx_vdec.cpp` to compile against this header |

## Changes inspected and discarded

| Component | Removed change | Reason |
| --- | --- | --- |
| `hardware/qcom/display` | Added visibility/export-dynamic flags | They were placed before `include $(CLEAR_VARS)` and had no effect |
| `build/core/binary.mk` | Global removal of plain `-Werror` | Not device-specific; dropped under minimization and validated by the final rebuild |
| `system/core/rootdir/init.rc` | Vendor eMMC mounts, touch-event sysfs writes, duplicate mkdir/mount lines | Refer to another board and are unused on W619's NAND layout |

`heads.txt` records the exact upstream commit used for each touched repository.
