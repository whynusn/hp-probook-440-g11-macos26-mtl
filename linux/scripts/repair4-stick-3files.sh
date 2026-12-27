#!/usr/bin/env bash
# repair4: force-copy the 3 converter-corrupted files (rsync -a had skipped them: same size+mtime) to the stick, verify.
set -uo pipefail
W=/home/wangyu/src/hp-xegfx/work
BS="$W/bs-7z/macOS Base System"
M="/run/media/wangyu/Install macOS Tahoe"
FILES=(
  "System/Library/dyld/dyld_shared_cache_x86_64"
  "usr/standalone/i386/Firmware.scap"
  "System/Library/PrivateFrameworks/TextToSpeech.framework/Versions/A/Resources/Rules.zrulepkg"
)

[ -d "$M/System/Library/dyld" ] || { echo "stick mount missing: $M"; exit 1; }

echo "== copy 3 files (cp -f, not rsync quick-check) =="
for f in "${FILES[@]}"; do
  echo "-- $f"
  cp -f "$BS/$f" "$M/$f" || echo "COPY FAILED $f"
done
sync

echo "== verify sha256 on stick vs 7z source =="
ALL_OK=1
for f in "${FILES[@]}"; do
  A=$(sha256sum "$BS/$f" | awk '{print $1}')
  B=$(sha256sum "$M/$f" | awk '{print $1}')
  if [ "$A" = "$B" ]; then echo "OK   $B  $f"; else echo "MISMATCH $f  src=$A  stick=$B"; ALL_OK=0; fi
done
echo "ALL_OK=$ALL_OK"

echo "== gate: stick vs p2tree (excluding .app and the 3 fixed files) =="
rsync -rcn --itemize-changes --no-owner --no-group --no-perms \
  --exclude "Install macOS Tahoe.app" \
  --exclude "System/Library/dyld/dyld_shared_cache_x86_64" \
  --exclude "usr/standalone/i386/Firmware.scap" \
  --exclude "System/Library/PrivateFrameworks/TextToSpeech.framework/Versions/A/Resources/Rules.zrulepkg" \
  "$W/p2tree/" "$M/" > /tmp/gate4.txt 2>&1
echo "diffs: $(grep -c '^>f' /tmp/gate4.txt || true)"
grep '^>f' /tmp/gate4.txt | head -10
sync
echo DONE
