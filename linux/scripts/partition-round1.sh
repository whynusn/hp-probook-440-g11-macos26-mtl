#!/bin/bash
# Round 1: free 150 GiB on /dev/nvme0n1 for macOS (Apple APFS).
# swapoff p5 -> btrfs online shrink -120G -> delete p5 -> shrink p4 -120G -> append p5 APFS 150G.
set -euo pipefail
DEV=/dev/nvme0n1
[ "$(id -u)" = 0 ] || { echo "run with sudo: sudo bash $0"; exit 2; }
[ -b "$DEV" ] || { echo "$DEV not found"; exit 2; }

echo "== before"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT "$DEV"
df -h /
swapon --show

ROOTDEV=$(findmnt -no SOURCE / | sed 's/\[.*//')
[ "$ROOTDEV" = "${DEV}p4" ] || { echo "root is on $ROOTDEV, not ${DEV}p4"; exit 2; }
blkid -o value -s TYPE "${DEV}p4" | grep -qx btrfs || { echo "${DEV}p4 is not btrfs"; exit 2; }

if swapon --show=NAME --noheadings | grep -qx "${DEV}p5"; then
  echo "== swapoff ${DEV}p5"
  swapoff "${DEV}p5"
fi

echo "== btrfs filesystem resize -120G /"
btrfs filesystem resize -120G /
btrfs filesystem usage / | head -8

echo "== delete p5"
sfdisk --no-reread --delete "$DEV" 5

echo "== shrink p4 by 120G"
echo ', -120G' | sfdisk --force --no-reread -N 4 "$DEV"

echo "== partx -u"
partx -u "$DEV" || blockdev --rereadpt "$DEV" || true

echo "== after shrink"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT "$DEV"
df -h /
cat /proc/partitions | grep nvme0n1

echo "== append p5 (Apple APFS, 150G)"
echo ', +150G, 7C3457EF-0000-11AA-AA11-00306543ECAC' | sfdisk --no-reread --append "$DEV"
partx -a "$DEV" || partprobe "$DEV" || true

echo "== final"
lsblk -o NAME,SIZE,TYPE,FSTYPE,PARTTYPENAME,MOUNTPOINT "$DEV"
df -h /
swapon --show
echo "DONE"
