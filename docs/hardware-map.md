# gta4xl hardware map (from the downstream kernel)

Source: `Linux4/android_kernel_samsung_gta4xl` (Linux 4.14.356),
`arch/arm64/boot/dts/exynos/exynos9610.dts` and
`arch/arm64/boot/dts/samsung/*gta4xl*`.

## Used in the mainline device tree

| Item | Value |
|---|---|
| CPUs | cpu0-3 Cortex-A53 (MPIDR 0x0-0x3), cpu4-7 Cortex-A73 (MPIDR 0x100-0x103), PSCI via SMC |
| GIC-400 | GICD 0x12301000, GICC 0x12302000, GICH 0x12304000, GICV 0x12306000, maintenance PPI 9 |
| Timer | PPIs 13/14/11/10, 26 MHz (bootloader does not set CNTFRQ_EL0) |
| PMU IRQs | A53: SPI 82-85, A73: SPI 96-99 |
| Chip ID | 0x10000000 |
| Pin controllers | ALIVE 0x11850000, CMGP 0x11c20000, DISPAUD 0x14a60000, FSYS 0x13490000, TOP 0x139b0000, SHUB 0x11080000 |
| ALIVE wakeup SPIs | gpa0 = SPI 0-7, gpa1 = SPI 8-15, gpa2 = SPI 16-23 |
| Keys | Vol Down gpa1-6, Vol Up gpa1-5, Power gpa1-7 (all active low) |
| RAM | 2 GB at 0x80000000 + 2 GB at 0x880000000 (4 GB tablet) |
| Framebuffer | reserved 0x1400000 at 0xca000000, panel HX83102E 1200x2000 |
| Reserved | 0x80000000+0x1000, abox 0xe9400000+0x2800000, modem 0xed000000+0x8a00000, cp log 0xf5a00000+0x1e00000, gnss 0xfb000000+0x800000, chub 0xfd000000+0x80000 |

## Not yet in mainline (what a desktop needs)

| Block | Downstream | Notes |
|---|---|---|
| UART0 | 0x13820000, SPI 246 | USI v2 serial; needs clocks. Good for debug if the board exposes it. |
| Clocks / power domains | `cal-if` + `clk-exynos9610.c`, `exynos-pd` | Being upstreamed separately (Exynos9610 CMU series). Everything below depends on it. |
| UFS | `drivers/scsi/ufs/ufs-exynos.c` | Extend mainline ufs-exynos. |
| USB | `dwc3-exynos`, `phy-exynos-usbdp` | New PHY driver. |
| Display | DECON + DSIM, panel HX83102E | Hard. |
| PMIC | `s2mpu09mfd`, `s2mpb03` | Check mainline Samsung PMIC support. |
| Touch | Himax `hxcommon` | No mainline equivalent. |
| Audio | Cirrus `cs47l15`, `cs35l41` | Mainline has Cirrus drivers. |
| GPU | Mali-G72 | Panfrost (Bifrost) once clocks and power domains exist. |
