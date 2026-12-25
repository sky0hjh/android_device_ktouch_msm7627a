#!/bin/sh

# Copyright (C) 2012 The CyanogenMod Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# ...

VENDOR=ktouch
DEVICE=msm7627a

OUT=vendor/$VENDOR/$DEVICE
mkdir -p $OUT

(echo '# Copyright (C) 2012 The CyanogenMod Project') > $OUT/$DEVICE-vendor.mk
(echo '#') > $OUT/$DEVICE-vendor.mk
(echo '# Licensed under the Apache License, Version 2.0 (the "License");') >> $OUT/$DEVICE-vendor.mk
(echo '# ...') >> $OUT/$DEVICE-vendor.mk
(echo '') >> $OUT/$DEVICE-vendor.mk
(echo 'PRODUCT_COPY_FILES += \\') >> $OUT/$DEVICE-vendor.mk

cat proprietary-files.txt | grep -v ^# | grep -v ^$ | while read LINE; do
    # 去除可能的行尾空格
    LINE=`echo $LINE | tr -d '\r'`
    if [ -z "$LINE" ]; then
        continue
    fi
    echo "    $OUT/proprietary/$LINE:system/$LINE \\" >> $OUT/$DEVICE-vendor.mk
done

(echo '') >> $OUT/$DEVICE-vendor.mk

# 生成 BoardConfigVendor.mk
(echo '# Copyright (C) 2012 The CyanogenMod Project') > $OUT/BoardConfigVendor.mk
(echo '') >> $OUT/BoardConfigVendor.mk

echo "专有驱动 Makefile 生成完毕！"
