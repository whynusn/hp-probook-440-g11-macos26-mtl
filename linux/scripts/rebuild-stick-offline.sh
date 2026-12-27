#!/usr/bin/env bash
# Rebuild the Kingston USB stick as an OFFLINE macOS installer.
#   p1 FAT32 1.2GB : EFI (OpenCore + apfs driver) + com.apple.recovery.boot fallback
#   p2 HFS+  rest  : BaseSystem tree + FULL "Install macOS Tahoe.app" with local SharedSupport
# Backups exist in /home/wangyu/src/hp-xegfx/work/stick-backup.
set -euo pipefail

W="/home/wangyu/src/hp-xegfx/work"
DISK=/dev/sda
M1=/mnt/usb-p1
M2=/mnt/usb-p2

echo "== sanity: target disk =="
lsblk -d -o NAME,SIZE,LABEL "$DISK"
SIZE=$(lsblk -b -d -n -o SIZE "$DISK")
if [ "$SIZE" -lt 50000000000 ] || [ "$SIZE" -gt 80000000000 ]; then
  echo "REFUSING: $DISK size $SIZE does not look like the 57.7G stick"; exit 1
fi
echo "OK: $DISK is the 57.7G stick, proceeding in 5s..."; sleep 5

echo "== 1. mount converted BaseSystem image read-only =="
mkdir -p /mnt/bsmnt
mount -o loop,ro -t hfsplus "$W/BaseSystem.hfs" /mnt/bsmnt

echo "== 2. extract correct tree =="
rm -rf "$W/p2tree" && mkdir -p "$W/p2tree"
rsync -a /mnt/bsmnt/ "$W/p2tree/"
umount /mnt/bsmnt
echo "files: $(find "$W/p2tree" -type f | wc -l), zero-size: $(find "$W/p2tree" -type f -size 0 | wc -l)"
B=$(stat -c %s "$W/p2tree/System/Library/CoreServices/boot.efi" || echo 0)
[ "$B" -gt 100000 ] || { echo "boot.efi broken ($B)"; exit 1; }

echo "== 3. drop in FULL installer app with local SharedSupport =="
rm -rf "$W/p2tree/Install macOS Tahoe.app"
cp -a "$W/payload-x/Applications/Install macOS Tahoe.app" "$W/p2tree/"
mkdir -p "$W/p2tree/Install macOS Tahoe.app/Contents/SharedSupport"
cp "$W/SharedSupport.dmg" "$W/p2tree/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg"
du -sh "$W/p2tree"

echo "== 4. unmount stick and repartition =="
umount /run/media/wangyu/KINGSTON 2>/dev/null || true
parted -s "$DISK" mklabel gpt
parted -s "$DISK" mkpart primary fat32 1MiB 1200MiB
parted -s "$DISK" set 1 esp on
parted -s "$DISK" mkpart primary hfs+ 1200MiB 100%
mkfs.vfat -F 32 -n KINGSTON "${DISK}1"
mkfs.hfsplus -v "Install macOS Tahoe" "${DISK}2"

echo "== 5. populate =="
mkdir -p $M1 $M2
mount "${DISK}1" $M1
mount -t hfsplus "${DISK}2" $M2
cp -a "$W/stick-backup/com.apple.recovery.boot" $M1/
rm -rf $M1/EFI
cp -a "/home/wangyu/src/hp-xegfx/efi-min/EFI" $M1/
cp -a "$W/p2tree/." $M2/
sync

echo "== 6. verify =="
ls -la $M1/EFI/OC/config.plist $M1/com.apple.recovery.boot/BaseSystem.dmg
ls -la "$M2/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg" "$M2/System/Library/CoreServices/boot.efi"
sha256sum $M1/EFI/OC/config.plist
echo "SharedSupport sha (expect f348bd397eaa927a5472227ae8d5ed25172f56f6):"
sha256sum "$M2/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg"
umount $M1 $M2
echo "DONE - stick rebuilt"
