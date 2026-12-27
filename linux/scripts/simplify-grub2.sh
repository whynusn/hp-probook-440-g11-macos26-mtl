#!/usr/bin/env bash
# simplify-grub2: fix the two issues from simplify-grub:
#  1) backup 10_linux.bak-orig in /etc/grub.d was executable -> grub-mkconfig ran it -> duplicate CachyOS entries
#  2) GRUB_DISABLE_ADVANCED is not exported by grub-mkconfig -> hardcode skip
set -e
OUT=/home/wangyu/src/hp-xegfx/work/grub-simplify2.txt
exec > >(tee "$OUT") 2>&1

echo "== move backup out of /etc/grub.d =="
mkdir -p /etc/grub.d.bak
mv -f /etc/grub.d/10_linux.bak-orig /etc/grub.d.bak/10_linux.bak-orig 2>/dev/null || true
ls -la /etc/grub.d/ | grep -E '10_linux|bak'

echo "== hardcode skip in 10_linux =="
sed -i 's/if \[ "x${GRUB_DISABLE_ADVANCED:-0}" != "x1" \]; then/if false; then/' /etc/grub.d/10_linux
grep -n 'if false; then\|GRUB_DISABLE_ADVANCED' /etc/grub.d/10_linux
sh -n /etc/grub.d/10_linux && echo "10_linux syntax OK"

echo "== regenerate grub.cfg =="
grub-mkconfig -o /tmp/grub.cfg.new 2>&1 | tail -3
echo "== menu entries =="
grep -n -E '^\s*(menuentry|submenu)' /tmp/grub.cfg.new
echo "== install =="
cp /tmp/grub.cfg.new /boot/grub/grub.cfg
chmod 600 /boot/grub/grub.cfg
sync
echo DONE
chmod 666 "$OUT"
