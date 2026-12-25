# K-Touch W619 device tree

CM9 / Android 4.0.4 board configuration for the K-Touch W619
(MSM7627A, NAND/YAFFS2, Adreno 200).

This repository is the device-specific source of truth for board makefiles,
ramdisk files, recovery additions, hardware configuration, the prebuilt
Root Explorer 3.3.5, Superuser preoptimization and the touch splash image.
It carries its own Git history and does not depend on another device tree.

The build uses `kernel/ktouch/msm7627a/zImage` from the matching independent
kernel repository and proprietary binaries from `vendor/ktouch/msm7627a`.

`prebuilt/splash_touch.img` is listed through the radio-image hook so that
the target-files package carries `RADIO/splash_touch.img`. The device
releasetools extension adds it to the full OTA and writes the `splash` MTD
partition near the end of installation.

`source-overlays/` contains the audited CM9 source patches, generated data
overlays and the `apply.sh` / `revert.sh` helpers. They remain data until
applied to a clean CM9 checkout, so the build never compiles these files
directly. The helper scripts locate the CM9 root from this device tree.

The helper scripts expect to be run from the Android tree root:

```sh
device/ktouch/msm7627a/extract-files.sh /path/to/extracted/system
```
