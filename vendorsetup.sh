#
# AERA Recovery build configuration for Samsung Galaxy M14 5G (m14x)
# Converted from working OrangeFox vendorsetup.sh (fox12_1)
#

FDEVICE="m14x"

aera_get_target_device() {
    local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
    if [ -n "$chkdev" ]; then
        AERA_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
        [ -n "$chkdev" ] && AERA_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" ] && [ -z "$AERA_BUILD_DEVICE" ]; then
    aera_get_target_device
fi

if [ "$1" = "$FDEVICE" ] || [ "$AERA_BUILD_DEVICE" = "$FDEVICE" ]; then
    export LC_ALL="C"
    export ALLOW_MISSING_DEPENDENCIES=true
    export TARGET_ARCH="arm64"

    # Build identity
    export AERA_MAINTAINER="MrPankaj24"
    export AERA_PRODUCT_PREFIX=AERA
    export AERA_BUILD_STATUS=Unofficial
    export AERA_BUILD_TYPE=Beta
    export AERA_VANILLA_BUILD=1
    export AERA_DEFAULT_LANGUAGE="en"
    export AERA_TARGET_DEVICES="m14x"
    unset AERA_MAINTAINER_PATCH_VERSION

    # Shell & binaries
    export AERA_USE_BASH_SHELL=1
    export AERA_ASH_IS_BASH=1
    export AERA_USE_TAR_BINARY=1
    export AERA_USE_SED_BINARY=1
    export AERA_USE_GREP_BINARY=1
    export AERA_USE_XZ_UTILS=1
    export AERA_USE_LZ4_BINARY=1
    export AERA_USE_ZSTD_BINARY=1
    export AERA_USE_BUSYBOX_BINARY=1
    export AERA_USE_DATE_BINARY=1
    export AERA_USE_UPDATED_MAGISKBOOT=1
    export AERA_USE_FSCK_EROFS_BINARY=1
    export AERA_USE_PATCHELF_BINARY=1

    # Settings persistence (matches AERA lighthouse reference; do not combine with AERA_USE_DATA_RECOVERY_FOR_SETTINGS)
    export AERA_SETTINGS_ROOT_DIRECTORY=/data/recovery
    export AERA_MISCELLANEOUS_ROOT_DIRECTORY=/sdcard
    export AERA_ALLOW_EARLY_SETTINGS_LOAD=1

    # Root Manager: AERA prebuilt offline assets do not ship kernelsu modules for 5.15.
    # Leave disabled so package_root_modules.py does not fail on 5.15.
    export AERA_ENABLE_ROOT_MANAGER=0
    unset AERA_ROOT_MODULE_KERNELS
fi
