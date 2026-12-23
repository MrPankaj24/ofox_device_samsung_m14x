#
# AERA Recovery settings for Samsung Galaxy M14 5G (m14x)
# Converted from working OrangeFox tree (fox12_1)
#

AERA_MAINTAINER := MrPankaj24

# Screen & indicators (1080x2408, 90Hz panel)
AERA_SCREEN_H := 2408
AERA_STATUS_H := 109
AERA_STATUS_INDENT_LEFT := 64
AERA_STATUS_INDENT_RIGHT := 64
AERA_USE_GREEN_LED := 0
AERA_FL_PATH1 := /sys/class/camera/flash/rear_flash

# Partitions, storage & tools (non-A/B with dedicated recovery partition)
AERA_ENABLE_ALL_PARTITION_TOOLS := 1
AERA_FORCE_DATA_FORMAT_F2FS := 1
AERA_WIPE_METADATA_AFTER_DATAFORMAT := 1
AERA_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO := 1
AERA_ENABLE_FRP_WIPE := 1
AERA_UNBIND_SDCARD_F2FS := 1
AERA_NO_TREBLE_COMPATIBILITY_CHECK := 1
# AERA_USE_LZ4_COMPRESSION := 1

# Networking (scsc_wlan.ko + cfg80211.ko prebuilt modules already present in ramdisk)
AERA_ENABLE_WLAN := 1
OF_ENABLE_WLAN := 1
AERA_ENABLE_MOBILE_DATA := 1
