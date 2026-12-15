#!/bin/bash

# Проверяем наличие устройства
DEVICE=/dev/sdb
#IMAGE=./output/first_prj/raspberrypi3/images/sdcard.img
IMAGE=./output/first_prj/raspberrypi/rpi3/images/sdcard.img


echo "Checking SD card..."

if [ ! -b "$DEVICE" ]; then
    echo "ERROR: SD card device not found!"
    exit 1
fi

# Проверяем образ
if [ ! -f "$IMAGE" ]; then
    echo "ERROR: Image not found!"
    exit 1
fi

# Проверяем размер устройства и образа
IMAGE_SIZE=$(stat -c%s "$IMAGE")
DEVICE_SIZE=$(sudo blockdev --getsize64 "$DEVICE")

echo "Image size:  $IMAGE_SIZE bytes"
echo "Device size: $DEVICE_SIZE bytes"

if [ "$DEVICE_SIZE" -lt "$IMAGE_SIZE" ]; then
    echo "ERROR: SD card is too small!"
    exit 1
fi

# Размонтируем все разделы карты
echo "Unmounting SD card partitions..."

for PART in ${DEVICE}*; do
    if [ -b "$PART" ]; then
        sudo umount "$PART" 2>/dev/null
    fi
done

# Записываем образ
echo "Writing image..."

sudo dd if="$IMAGE" of="$DEVICE" bs=4M status=progress conv=fsync

if [ $? -ne 0 ]; then
    echo "ERROR: Image writing failed!"
    exit 1
fi

# Синхронизация
sync

echo "Writing completed successfully."

