#!/usr/bin/env bash
# fix-stick-owner: the 3 files cp'd as wangyu got on-disk uid 1000; macOS requires dyld cache owned by root (uid 0).
set -uo pipefail
W=/home/wangyu/src/hp-xegfx/work
DEV=/dev/sda2
M=/mnt/usb-p2

if mountpoint -q "/run/media/wangyu/Install macOS Tahoe" 2>/dev/null; then
  udisksctl unmount -b "$DEV" 2>/dev/null || true
fi
mkdir -p "$M"
mountpoint -q "$M" || mount -t hfsplus "$DEV" "$M" || { echo "MOUNT FAILED"; exit 1; }

echo "== files owned by uid 1000 on stick (expect only the 3 cp'd files) =="
find "$M" -xdev -uid 1000 -print 2>/dev/null | head -50

echo "== fix ownership/mode of 3 files to match p2tree =="
for f in \
  "System/Library/dyld/dyld_shared_cache_x86_64" \
  "usr/standalone/i386/Firmware.scap" \
  "System/Library/PrivateFrameworks/TextToSpeech.framework/Versions/A/Resources/Rules.zrulepkg"; do
  chown --reference="$W/p2tree/$f" "$M/$f"
  chmod --reference="$W/p2tree/$f" "$M/$f"
  ls -ln "$M/$f"
done

echo "== any uid 1000 left? =="
find "$M" -xdev -uid 1000 -print 2>/dev/null | head -20

echo "== dyld sha on stick (expect e5f4c3ff...) =="
sha256sum "$M/System/Library/dyld/dyld_shared_cache_x86_64"

sync
umount "$M"
echo DONE
