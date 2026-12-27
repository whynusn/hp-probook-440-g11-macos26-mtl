#!/bin/sh
# efi-diag.sh: mount the internal EFI (clear its dirty flag first) and the USB EFI, dump what is there.
# Read-only apart from fsck_msdos -y clearing the dirty flag on disk0s1.
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
OUT=/tmp/efi-diag.txt
{
  echo "=== fsck disk0s1"
  fsck_msdos -y /dev/rdisk0s1 2>&1 | tail -5
  echo "=== mount"
  diskutil mount disk0s1 2>&1
  diskutil mount disk2s1 2>&1
  echo "=== disk0s1 tree"
  find "/Volumes/NO NAME" -maxdepth 4 2>/dev/null | head -300
  echo "=== disk2s1 tree"
  find /Volumes/KINGSTON -maxdepth 3 2>/dev/null | head -120
  echo "=== cfg files on disk0s1"
  for f in $(find "/Volumes/NO NAME" -type f \( -iname 'grub.cfg' -o -iname '*.cfg' -o -iname '*.conf' \) 2>/dev/null | head -20); do
    echo "--- $f"
    head -120 "$f"
  done
  echo "=== nvram boot entries"
  nvram -p 2>/dev/null | grep -i -E 'Boot|efi-boot|BootOrder' | head -30
} > "$OUT" 2>&1
chmod 644 "$OUT"
cat "$OUT"
