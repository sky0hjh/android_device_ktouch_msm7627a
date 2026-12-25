#!/bin/sh

# Copyright (C) 2012 The CyanogenMod Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

VENDOR=ktouch
DEVICE=msm7627a

# 检查是否传入了本地 system 目录参数（例如：./extract-files.sh ~/w619/system）
# 如果未传入，则尝试通过 adb 从真机直接拉取
SRC=$1

if [ -z "$SRC" ]; then
    BASEDIR=vendor/$VENDOR/$DEVICE/proprietary
    rm -rf $BASEDIR
    mkdir -p $BASEDIR

    echo "正在从通过 ADB 连接的真机中提取驱动..."
    for FILE in `cat proprietary-files.txt | grep -v ^# | grep -v ^$`; do
        DIR=`dirname $FILE`
        mkdir -p $BASEDIR/$DIR
        adb pull /system/$FILE $BASEDIR/$FILE
    done
else
    # 从解包后的本地目录提取
    BASEDIR=vendor/$VENDOR/$DEVICE/proprietary
    rm -rf $BASEDIR
    mkdir -p $BASEDIR

    echo "正在从本地目录 $SRC 中提取驱动..."
    for FILE in `cat proprietary-files.txt | grep -v ^# | grep -v ^$`; do
        DIR=`dirname $FILE`
        mkdir -p $BASEDIR/$DIR
        if [ -f "$SRC/$FILE" ]; then
            cp $SRC/$FILE $BASEDIR/$FILE
        else
            echo "警告: 未找到文件 $SRC/$FILE"
        fi
    done
fi

./setup-makefiles.sh
