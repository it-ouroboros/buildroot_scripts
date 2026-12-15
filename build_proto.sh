#Add externally for concrete project
#!/bin/bash
#set -e
# ==================================================
# Project configuration
# ==================================================
#PRJ_NAME="first_prj"
#BRD_VENDOR="raspberry"
#BRD_NAME="rpi3"

# ==================================================
# Project directories
# ==================================================
#ROOT="$HOME/..."

BUILDROOT="$ROOT/all_for_buildroot/buildroot"
PROJECT="$ROOT/projects/$PRJ_NAME"
OUTPUT="$ROOT/output/$PRJ_NAME/$BRD_VENDOR/$BRD_NAME"
DL="$ROOT/dl"

# ==================================================
# Help
# ==================================================

show_help()
{
    cat << EOF
Buildroot build script
Usage:	./build.sh [command]

Commands:
    help			- Show this help.

    ${BRD_NAME}_defconfig	- Load board default configuration.
    menuconfig 			- Configure Buildroot.
    linux-menuconfig 		- Configure Linux Kernel.
    busybox-menuconfig 		- Configure BusyBox.
    savedefconfig 		- Save minimal Buildroot configuration.
    build 			- Build complete system (multithreading build).
    clean 			- Clean build results, keep download cache.
    distclean 			- Remove build results and generated configuration.

    Any other Buildroot target 	- Passed directly to make.

Examples:
    ./build.sh help
    ./build.sh ${BRD_NAME}_defconfig
    ./build.sh menuconfig
    ./build.sh linux-menuconfig
    ./build.sh busybox-menuconfig
    ./build.sh savedefconfig
    ./build.sh build
    ./build.sh clean
EOF
}

# ==================================================
# Command handling
# ==================================================

if [[ "$1" == "help" || "$1" == "--help" || "$1" == "-h" ]]; then
    show_help
    exit 0
fi

# ==================================================
# Check directories
# ==================================================

if [ ! -f "$BUILDROOT/Makefile" ]; then
    echo "ERROR: Buildroot directory not found:"
    echo "$BUILDROOT"
    exit 1
fi

if [ ! -f "$PROJECT/external.desc" ]; then
    echo "ERROR: BR2_EXTERNAL directory not found:"
    echo "$PROJECT"
    exit 1
fi

# ==================================================
# Prepare directories
# ==================================================

mkdir -p "$OUTPUT"
mkdir -p "$DL"

# ==================================================
# Command aliases
# ==================================================

if [[ "$1" == "build" ]]; then
    shift
fi

# ==================================================
# Buildroot
# ==================================================

JOBS=$(nproc)	#count of threads

make -C "$BUILDROOT" \
    -j"$JOBS" \
    O="$OUTPUT" \
    BR2_EXTERNAL="$PROJECT" \
    BR2_DL_DIR="$DL" \
    "$@"		#add ALL arguments to make

