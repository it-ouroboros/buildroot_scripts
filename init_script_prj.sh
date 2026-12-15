#!/bin/bash

#***********
# use to generate template project folder
# example: init_script_prj.sh raspberrypi raspberrypi3
#***********

set -e

# Check command-line arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <vendor_name> <board_name>"
    exit 1
fi

VENDOR="$1"
BOARD="$2"

# Create project directories
mkdir -p ./configs
mkdir -p "./board/${VENDOR}/${BOARD}/rootfs_overlay/etc"
mkdir -p "./board/${VENDOR}/${BOARD}/rootfs_overlay/usr"
mkdir -p "./board/${VENDOR}/${BOARD}/patches/linux"
mkdir -p ./package
mkdir -p ./scripts
mkdir -p ./docs

# Create external.desc
cat > ./external.desc << EOF
name: EMBEDDED
desc: Embedded Linux Project
EOF

# Create Config.in
cat > ./Config.in << 'EOF'
#source "$BR2_EXTERNAL_EMBEDDED_PATH/package/myapp/Config.in"
EOF

# Create external.mk
cat > ./external.mk << 'EOF'
include $(sort $(wildcard $(BR2_EXTERNAL_EMBEDDED_PATH)/package/*/*.mk))
EOF

echo "External Buildroot structure created."
echo "Vendor: ${VENDOR}"
echo "Board: ${BOARD}"
