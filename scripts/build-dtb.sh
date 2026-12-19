#!/bin/sh
# Apply the patch series to a mainline checkout and build + validate the dtb.
# Usage: scripts/build-dtb.sh /path/to/linux
# Base commit of the series: 01501348095533e86c662735e2b45e32950f77a6 (Linux 7.4-dev, 2026-12-18)
# Needs: aarch64-linux-gnu-gcc, flex, bison, python3 with dtschema (pip install dtschema)
set -e
LINUX=${1:?usage: $0 /path/to/linux}
HERE=$(cd "$(dirname "$0")/.." && pwd)
cd "$LINUX"
git am "$HERE"/patches/*.patch
export ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu-
make defconfig
make CHECK_DTBS=y W=1 exynos/exynos9610-gta4xl.dtb
ls -l arch/arm64/boot/dts/exynos/exynos9610-gta4xl.dtb
