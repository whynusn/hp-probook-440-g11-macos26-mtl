#!/bin/sh
# add-macos-grub.sh: run in CachyOS (Linux):  sudo sh add-macos-grub.sh
#
# Adds a "macOS (OpenCore)" entry to the GRUB menu. It chainloads OpenCore from the internal EFI partition
# (\EFI\OC\OpenCore.efi, already copied there from the USB stick), so macOS boots without the USB.
# The GRUB config lives on the btrfs root (disk0s4), which macOS cannot write; that is why this runs in Linux.
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }

CFG=/etc/grub.d/45_macos
cat > "$CFG" <<'EOF'
#!/bin/sh
exec tail -n +3 $0
menuentry "macOS (OpenCore)" --class macos {
    insmod part_gpt
    insmod fat
    insmod chain
    insmod search_fs_file
    search --no-floppy --file --set=root /EFI/cachyos/grubx64.efi
    chainloader /EFI/OC/OpenCore.efi
}
EOF
chmod 755 "$CFG"

GRUB_CFG=/boot/grub/grub.cfg
[ -f "$GRUB_CFG" ] || { echo "ERROR: $GRUB_CFG not found"; exit 1; }
grub-mkconfig -o "$GRUB_CFG"

echo ""
echo "done: 'macOS (OpenCore)' is now in the GRUB menu."
echo "Optional: also add a firmware boot entry (F9 menu) for OpenCore:"
echo "  sudo efibootmgr -c -d /dev/nvme0n1 -p 1 -L \"OpenCore\" -l '\\EFI\\OC\\OpenCore.efi'"
