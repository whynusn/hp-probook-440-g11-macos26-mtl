#!/usr/bin/env bash
# dump-grub: copy grub.cfg to a readable location and list menu entries
OUT=/home/wangyu/src/hp-xegfx/work/grub-menu.txt
cp /boot/grub/grub.cfg /home/wangyu/src/hp-xegfx/work/grub.cfg.txt
chmod 666 /home/wangyu/src/hp-xegfx/work/grub.cfg.txt
{
  echo "== menuentry / submenu lines =="
  grep -n -E '^\s*(menuentry|submenu)' /boot/grub/grub.cfg
  echo
  echo "== total lines: $(wc -l < /boot/grub/grub.cfg) =="
} > "$OUT" 2>&1
chmod 666 "$OUT"
cat "$OUT"
