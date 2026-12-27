#!/usr/bin/env bash
# Diagnose + re-copy the corrupted SharedSupport.dmg on the stick, then checksum-verify the whole tree.
set -uo pipefail
W=/home/wangyu/src/hp-xegfx/work
M2=/mnt/usb-p2
SRC="$W/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg"
DST="$M2/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg"

mountpoint -q "$M2" || mount -t hfsplus /dev/sda2 "$M2" || { echo "MOUNT FAILED"; exit 1; }

echo "== [0] source sha (expect f348bd397eaa927a5472227ae8d5ed25172f56f6) =="
sha256sum "$SRC"

echo "== [1] corrupt-region diagnosis (first 30 diffs) =="
cmp -l "$SRC" "$DST" 2>&1 | head -30 | awk '{printf "diff@%d (%.2f GB) src=%s dst=%s\n", $1, $1/1073741824, $2, $3}'

echo "== [2] re-copy =="
rm -f "$DST"
cp "$SRC" "$DST"
sync
echo "copy exit=$? size: $(stat -c %s "$DST") (expect 18364018047)"

echo "== [3] verify dmg =="
sha256sum "$DST"

echo "== [4] full-tree checksum compare/fix (reads both sides, ~15-20 min) =="
rsync -rc --itemize-changes --no-owner --no-group --no-perms "$W/p2tree/" "$M2/" | tee /tmp/p2fix.txt | head -40
echo "mismatched files fixed: $(grep -cv '^\.\.\.\.\.\.\.\.' /tmp/p2fix.txt || true)"

echo "== [5] final dmg sha =="
sha256sum "$DST"

sync
umount "$M2"
echo DONE
