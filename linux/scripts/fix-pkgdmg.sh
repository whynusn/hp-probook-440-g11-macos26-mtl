#!/usr/bin/env bash
# fix-pkgdmg: Apple's postinstall copies the InstallAssistant.pkg ITSELF as SharedSupport.dmg (pkgdmg hybrid).
# Our extracted plain UDIF dmg lacks the XAR wrapper -> osinstallersetupd "pkgdmg is missing a footer" -> error 255.
set -uo pipefail
W=/home/wangyu/src/hp-xegfx/work
PKG="$W/InstallAssistant-26.7-25G229.pkg"
DEV=/dev/sda2
M=/mnt/usb-p2
APP="Install macOS Tahoe.app/Contents/SharedSupport"

if mountpoint -q "/run/media/wangyu/Install macOS Tahoe" 2>/dev/null; then
  udisksctl unmount -b "$DEV" 2>/dev/null || true
fi
mkdir -p "$M"
mountpoint -q "$M" || mount -t hfsplus "$DEV" "$M" || { echo "MOUNT FAILED"; exit 1; }

echo "== [1] p2tree master: replace dmg with pkg (reflink) =="
rm -f "$W/p2tree/$APP/SharedSupport.dmg"
cp --reflink=auto "$PKG" "$W/p2tree/$APP/SharedSupport.dmg"
ls -l "$W/p2tree/$APP/SharedSupport.dmg"

echo "== [2] stick: replace dmg with pkg (18.38GB, ~40 min) =="
rm -f "$M/$APP/SharedSupport.dmg"
cp "$PKG" "$M/$APP/SharedSupport.dmg"
sync
chown 0:0 "$M/$APP/SharedSupport.dmg"
chmod 644 "$M/$APP/SharedSupport.dmg"
ls -ln "$M/$APP/SharedSupport.dmg"

echo "== [3] chown app tree to root:wheel (match real install) =="
chown -R 0:0 "$M/Install macOS Tahoe.app"
chown -R 0:0 "$W/p2tree/Install macOS Tahoe.app"

echo "== [4] verify sha256 (expect 23261873087fcca0432e6ccc293c858ed9ce5d22c528fff801bb1653786fa9ae) =="
sha256sum "$PKG" "$M/$APP/SharedSupport.dmg"

echo "== [5] koly footer check on stick file =="
tail -c 512 "$M/$APP/SharedSupport.dmg" | head -c 4 | xxd

sync
umount "$M"
echo DONE
