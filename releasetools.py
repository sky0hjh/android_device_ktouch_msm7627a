"""W619 OTA extension: keep the splash partition in sync with the ROM."""

import common


def FullOTA_InstallEnd(info):
    data = info.input_zip.read("RADIO/splash_touch.img")
    if len(data) > 0x100000:
        raise ValueError("splash_touch.img exceeds the 1 MiB splash partition")
    common.ZipWriteStr(info.output_zip, "splash_touch.img", data)
    info.script.WriteRawImage("/splash", "splash_touch.img")
