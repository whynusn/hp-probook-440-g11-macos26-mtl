#!/usr/bin/env bash
# Final repair: diagnose corrupt region, re-copy dmg from verified source, fill skipped dirs, verify all.
set -uo pipefail
W=/home/wangyu/src/hp-xegfx/work
M2=/mnt/usb-p2
SRC="$W/SharedSupport.dmg"
DST="$M2/Install macOS Tahoe.app/Contents/SharedSupport/SharedSupport.dmg"
DEV=$(lsblk -rno NAME,LABEL | awk '$2 ~ /^Install/ {print "/dev/"$1; exit}')
[ -n "$DEV" ] || { echo "stick not found (re-plug?)"; exit 1; }
echo "using $DEV"
mountpoint -q "$M2" || mount -t hfsplus "$DEV" "$M2" || { echo "MOUNT FAILED"; exit 1; }

echo "== [0] reference =="
sha256sum "$SRC"
REF=$(sha256sum "$SRC" | awk '{print $1}')

echo "== [1] corrupt-region diagnosis (first 20 diffs) =="
cmp -l "$SRC" "$DST" 2>&1 | head -20 | awk '{printf "diff@%d (%.2f GB)\n", $1, $1/1073741824}'

echo "== [2] re-copy =="
rm -f "$DST"
cp "$SRC" "$DST"
sync
echo "size: $(stat -c %s "$DST")"

echo "== [3] verify dmg =="
sha256sum "$DST"
GOT=$(sha256sum "$DST" | awk '{print $1}')
if [ "$GOT" = "$REF" ]; then echo "SHA MATCH ✓✓✓"; VERDICT=DMG_OK; else echo "SHA MISMATCH ✗ ($GOT)"; VERDICT=STICK_BAD; fi

echo "== [4] refill any missing/diff files (incl. EIO-skipped dirs) =="
rsync -rc --itemize-changes --no-owner --no-group --no-perms "$W/p2tree/" "$M2/" > /tmp/p2fix2.txt 2>&1
echo "items needing transfer this pass: $(grep -c '^>f' /tmp/p2fix2.txt || true); mkdir/other errors: $(grep -c 'failed' /tmp/p2fix2.txt || true)"

echo "== [5] perms+times restore =="
rsync -a --no-owner --no-group "$W/p2tree/" "$M2/"

echo "== [6] final dmg sha =="
sha256sum "$DST"
sync
umount "$M2"
echo "VERDICT: $VERDICT"
echo DONE
