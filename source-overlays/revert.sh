#!/bin/sh
set -eu
HERE=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/../../../.." && pwd)
if [ "$#" -ge 1 ]; then ROOT=$1; fi
for repo in \
  bionic bootable/recovery build dalvik development external/busybox external/e2fsprogs \
  external/svox external/zlib frameworks/base hardware/libhardware_legacy \
  packages/apps/Email packages/apps/Exchange packages/apps/QuickSearchBox \
  packages/apps/SpeechRecorder packages/apps/Superuser packages/apps/Torch \
  packages/apps/VideoEditor packages/apps/VoiceDialer system/core system/su \
  vendor/cm vendor/qcom/opensource/omx/mm-core libcore
do
  git -C "$ROOT/$repo" checkout HEAD -- .
done
rm -rf "$ROOT/external/busybox/include-minimal"
git -C "$ROOT/external/busybox" checkout HEAD -- include-minimal
rm -rf "$ROOT/libcore/luni/src/main/files/cacerts"
git -C "$ROOT/libcore" checkout HEAD -- luni/src/main/files/cacerts
rm -f "$ROOT/vendor/cm/prebuilt/common/bootanimation/w619-touch.zip"
echo "Restored CM9 source repositories to HEAD"
