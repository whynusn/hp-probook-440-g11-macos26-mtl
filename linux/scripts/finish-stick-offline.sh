#!/usr/bin/env bash
# Complete the offline-installer stick: partitions/mkfs already done.
set -euo pipefail
W="/home/wangyu/src/hp-xegfx/work"
M1=/mnt/usb-p1
M2=/mnt/usb-p2
DISK=/dev/sda

mkdir -p $M1 $M2
mountpoint -q $M1 || mount "${DISK}1" $M1
mountpoint -q $M2 || mount -t hfsplus "${DISK}2" $M2

echo "== p1: recovery fallback + EFI =="
rm -rf $M1/EFI $M1/com.apple.recovery.boot
rsync -a --no-owner --no-group --no-perms "$W/stick-backup/com.apple.recovery.boot" $M1/
rsync -a --no-owner --no-group --no-perms "/home/wangyu/src/hp-xegfx/efi-min/EFI" $M1/
sync

echo "== p2: full installer tree =="
rsync -a "$W/p2tree/" $M2/
sync

echo "== verify =="
ls -la $M1/EFI/OC/config.plist $M1/EFI/OC/Drivers/apfs_aligned.efi $M1/com.apple.recovery.boot/BaseSystem.dmg
ls -la "$M2/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg" "$M2/System/Library/CoreServices/boot.efi"
echo "config sha (expect fd6842218c7a2b2400d1341da0a334cda354c18425b3d870f7a1580c2bf6b655):"
sha256sum $M1/EFI/OC/config.plist
echo "SharedSupport sha (expect f348bd397eaa927a5472227ae8d5ed25172f56f6):"
sha256sum "$M2/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg"
umount $M1 $M2
echo "DONE"
