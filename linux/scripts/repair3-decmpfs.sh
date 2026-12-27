#!/usr/bin/env bash
# repair3: rebuild all decmpfs-converted-corrupt files from the 7z tree, apply to p2tree AND stick, verify.
set -uo pipefail
W=/home/wangyu/src/hp-xegfx/work
M2=/mnt/usb-p2
DEV=$(lsblk -rno NAME,LABEL | awk '$2 ~ /^Install/ {print "/dev/"$1; exit}')
[ -n "$DEV" ] || { echo "stick not found"; exit 1; }
echo "using $DEV"

echo "== [1] compare bs-7z vs p2tree (root) =="
python3 /home/wangyu/src/hp-xegfx/scripts/compare-trees.py > /tmp/compare3.txt 2>&1 || true
tail -5 /tmp/compare3.txt
N=$(wc -l < /tmp/fixlist.txt)
[ "$N" -gt 0 ] || { echo "fixlist empty - nothing to fix?"; }
echo "fixlist: $N files"

echo "== [2] apply to p2tree =="
rsync -a --no-owner --no-group --files-from=/tmp/fixlist.txt "$W/bs-7z/macOS Base System/" "$W/p2tree/"

echo "== [3] mount stick and apply =="
mountpoint -q "$M2" || mount -t hfsplus "$DEV" "$M2" || { echo "MOUNT FAILED"; exit 1; }
rsync -a --no-owner --no-group --files-from=/tmp/fixlist.txt "$W/bs-7z/macOS Base System/" "$M2/"
sync

echo "== [4] gate: p2tree vs stick checksum pass (exclude .app) =="
rsync -rcn --itemize-changes --no-owner --no-group --no-perms --exclude "Install macOS Tahoe.app" "$W/p2tree/" "$M2/" > /tmp/gate3.txt 2>&1
GATE=$(grep -c '^>f' /tmp/gate3.txt || true)
echo "files still differing: $GATE"
grep '^>f' /tmp/gate3.txt | head -20

echo "== [5] dyld cache sha on stick (expect e5f4c3ff1cd2d985d6c3d370aa34a22034f6f815bcc4a2f0a044093e39e7dceb) =="
sha256sum "$M2/System/Library/dyld/dyld_shared_cache_x86_64"

sync
umount "$M2"
echo DONE
