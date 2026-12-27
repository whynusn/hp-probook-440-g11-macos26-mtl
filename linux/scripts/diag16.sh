#!/bin/sh
# R16 diagnostics - run from macOS single-user shell (root#):
#   sh /Volumes/usb/XEGFX-EXCHANGE/diag16.sh
D=/Volumes/usb/diag16
mkdir -p "$D" || { echo "FAIL: cannot mkdir $D (stick mounted?)"; exit 1; }
date > "$D/when.txt"
echo "[1/7] dmesg"; dmesg > "$D/dmesg.txt" 2>&1
echo "[2/7] kextstat"; kextstat > "$D/kextstat.txt" 2>&1
echo "[3/7] ioreg full (patience, up to a minute)"; ioreg -l -w 0 > "$D/ioreg-full.txt" 2>&1
echo "[4/7] ioreg device tree"; ioreg -l -p IODeviceTree > "$D/ioreg-dt.txt" 2>&1
echo "[5/7] nvram"; nvram -p > "$D/nvram.txt" 2>&1
echo "[6/7] greps"
grep -i -E 'intelxe|intelfb|framebuffer|iondrv|gop|console|display|backlight' "$D/dmesg.txt" > "$D/gfx-grep.txt" 2>&1
grep -i -E 'usb|xhc|hid|ps2|keyboard|mouse' "$D/dmesg.txt" > "$D/input-grep.txt" 2>&1
grep -i 'IntelXe' "$D/ioreg-full.txt" > "$D/ioreg-intelxe.txt" 2>&1
sysctl -a 2>/dev/null | grep -i -E 'intelxe|xegfx' > "$D/sysctl.txt" 2>&1
echo "[7/7] sync"; sync
echo "DONE - files saved to /Volumes/usb/diag16 - now hold power 5s to shut down"
