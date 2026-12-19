# gta4xl-mainline

Mainline Linux bring-up for the Samsung Galaxy Tab S6 Lite 2020 (SM-P610 / SM-P615,
Exynos 9611, codename `gta4xl`).

## Status

| Piece | State |
|---|---|
| Device tree (SoC + board + pinctrl banks) | Written, compiles with `W=1`, passes `dtbs_check` against mainline 7.4-dev |
| Boots on the tablet | **Never tested.** No hardware access when this was written. |
| Anything past a framebuffer | Not started. Needs the Exynos9610 clock/power-domain series upstream first. |

The simple-framebuffer pixel format (`a8r8g8b8`) and the idea that the stock bootloader's
display keeps refreshing are assumptions that must be checked on the device.

## Layout

- `patches/` - three patches against mainline (`git am`), base `01501348095533e86c662735e2b45e32950f77a6`
- `dts/` - the same files, readable without applying the patches
- `docs/hardware-map.md` - every value used, and where it came from downstream
- `scripts/build-dtb.sh` - apply, build and validate against a mainline checkout

Values come from `Linux4/android_kernel_samsung_gta4xl` (Linux 4.14.356).

## Next steps

1. Build a kernel + initramfs and a Samsung-format boot image, flash, and report what the screen does.
2. Track the Exynos9610 clock series and add the CMU nodes when they land.
3. Then UFS, USB, display, in that order.

Flashing risk: unlocking the bootloader wipes the tablet and trips Knox permanently. Keep the
stock firmware for your exact model.
