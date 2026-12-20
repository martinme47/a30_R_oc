#!/bin/bash


export PLATFORM_VERSION=11
export ANDROID_MAJOR_VERSION=r
export ARCH=arm64
export CROSS_COMPILE="${CROSS_COMPILE:-$PWD/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin/aarch64-linux-android-}"

HOSTCFLAGS="-Wall -Wmissing-prototypes -Wstrict-prototypes -O2 -fomit-frame-pointer -std=gnu89 -fcommon"

make ARCH=arm64 CROSS_COMPILE="$CROSS_COMPILE" CCACHE= HOSTCFLAGS="$HOSTCFLAGS" exynos7885-a30_defconfig
make ARCH=arm64 CROSS_COMPILE="$CROSS_COMPILE" CCACHE= HOSTCFLAGS="$HOSTCFLAGS" -j4
