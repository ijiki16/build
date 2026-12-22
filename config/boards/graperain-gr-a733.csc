# Allwinner A733 octa-core 2-16GB LPDDR5 eMMC GBE WiFi6/BT HDMI USB-C DP NVMe
BOARD_NAME="GR-A733"
BOARD_VENDOR="graperain"
BOARDFAMILY="sun60iw2"
BOARD_MAINTAINER="ijiki16"
INTRODUCED="2026"
KERNEL_TARGET="vendor"
KERNEL_TEST_TARGET="vendor"
IMAGE_PARTITION_TABLE="msdos"

BOOT_FDT_FILE="allwinner/sun60i-a733-graperain-gr-a733.dtb"

# AIC8800D80 combo: BT is UART HCI on ttyS1 and needs userspace bring-up
SUN60IW2_UART_BT="yes"

# Boot files from the Graperain a733_debian_pro3_uart0 image.
# The board has no SPI NOR. The build needs the variable, so use the SD card file.
SUNXI_BOOT0_SDCARD_FEX="${SRC}/packages/blobs/sunxi/sun60iw2/boot0_sdcard_graperain-gr-a733.fex"
SUNXI_BOOT0_SPINOR_FEX="${SUNXI_BOOT0_SDCARD_FEX}"
SUNXI_SYS_CONFIG_FEX="${SRC}/packages/blobs/sunxi/sun60iw2/sys_config_graperain-gr-a733.fex"

# Invalidate U-Boot cache if any of the blobs change
UBOOT_HASH_EXTRA="$(cat "${SUNXI_BOOT0_SDCARD_FEX}" "${SUNXI_SYS_CONFIG_FEX}" | sha256sum | cut -d' ' -f1)"
