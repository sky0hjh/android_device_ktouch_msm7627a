#!/bin/sh
set -eu
HERE=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/../../../.." && pwd)
if [ "$#" -ge 1 ]; then ROOT=$1; fi

apply_patch() {
  git -C "$ROOT/$1" apply --binary "$HERE/patches/$2.patch"
}

git -C "$ROOT/bionic" apply --check --binary "$HERE/patches/bionic.patch"
for spec in \
  "bootable/recovery bootable-recovery" \
  "build build" \
  "dalvik dalvik" \
  "development development" \
  "external/busybox external-busybox" \
  "external/e2fsprogs external-e2fsprogs" \
  "external/svox external-svox" \
  "external/zlib external-zlib" \
  "frameworks/base frameworks-base" \
  "hardware/libhardware_legacy hardware-libhardware_legacy" \
  "packages/apps/Email app-email" \
  "packages/apps/Exchange app-exchange" \
  "packages/apps/QuickSearchBox app-quicksearchbox" \
  "packages/apps/SpeechRecorder app-speechrecorder" \
  "packages/apps/Superuser app-superuser" \
  "packages/apps/Torch app-torch" \
  "packages/apps/VideoEditor app-videoeditor" \
  "packages/apps/VoiceDialer app-voicedialer" \
  "system/core system-core" \
  "system/su system-su" \
  "vendor/cm vendor-cm" \
  "vendor/qcom/opensource/omx/mm-core vendor-qcom-omx"
do
  set -- $spec
  git -C "$ROOT/$1" apply --check --binary "$HERE/patches/$2.patch"
done

apply_patch bionic bionic
for spec in \
  "bootable/recovery bootable-recovery" \
  "build build" \
  "dalvik dalvik" \
  "development development" \
  "external/busybox external-busybox" \
  "external/e2fsprogs external-e2fsprogs" \
  "external/svox external-svox" \
  "external/zlib external-zlib" \
  "frameworks/base frameworks-base" \
  "hardware/libhardware_legacy hardware-libhardware_legacy" \
  "packages/apps/Email app-email" \
  "packages/apps/Exchange app-exchange" \
  "packages/apps/QuickSearchBox app-quicksearchbox" \
  "packages/apps/SpeechRecorder app-speechrecorder" \
  "packages/apps/Superuser app-superuser" \
  "packages/apps/Torch app-torch" \
  "packages/apps/VideoEditor app-videoeditor" \
  "packages/apps/VoiceDialer app-voicedialer" \
  "system/core system-core" \
  "system/su system-su" \
  "vendor/cm vendor-cm" \
  "vendor/qcom/opensource/omx/mm-core vendor-qcom-omx"
do
  set -- $spec
  apply_patch "$1" "$2"
done

rm -rf "$ROOT/external/busybox/include-minimal"
cp -a "$HERE/overlays/external/busybox/include-minimal" "$ROOT/external/busybox/include-minimal"
rm -rf "$ROOT/libcore/luni/src/main/files/cacerts"
cp -a "$HERE/overlays/libcore/luni/src/main/files/cacerts" "$ROOT/libcore/luni/src/main/files/cacerts"
mkdir -p "$ROOT/vendor/cm/prebuilt/common/bootanimation"
cp -a "$HERE/overlays/vendor/cm/prebuilt/common/bootanimation/w619-touch.zip" "$ROOT/vendor/cm/prebuilt/common/bootanimation/w619-touch.zip"
echo "Applied W619 CM9 overlays to $ROOT"
