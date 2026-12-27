#!/usr/bin/env bash
# fix-efi-fsck: FAT32 corruption renamed VoodooPS2Keyboard.kext -> FSCK0000.000 on internal EFI; restore it.
OUT=/home/wangyu/src/hp-xegfx/work/fix-efi.txt
exec > >(tee "$OUT") 2>&1
echo "== FSCK* entries under /boot/efi =="
find /boot/efi -iname 'FSCK*' 2>/dev/null
echo "== copy internal config for diff =="
cp /boot/efi/EFI/OC/config.plist /home/wangyu/src/hp-xegfx/work/efi-internal-config.plist
chmod 666 /home/wangyu/src/hp-xegfx/work/efi-internal-config.plist
echo "== rename FSCK0000.000 -> VoodooPS2Keyboard.kext =="
P=/boot/efi/EFI/OC/Kexts/VoodooPS2Controller.kext/Contents/PlugIns
if [ -d "$P/FSCK0000.000" ] && [ ! -e "$P/VoodooPS2Keyboard.kext" ]; then
  mv "$P/FSCK0000.000" "$P/VoodooPS2Keyboard.kext" && echo renamed
fi
ls -la "$P"
echo "== verify Info.plist =="
ls -la "$P/VoodooPS2Keyboard.kext/Contents/Info.plist" 2>&1
echo "== other FSCK entries left? =="
find /boot/efi -iname 'FSCK*' 2>/dev/null
echo "== HybridPM.kext vs .bak =="
ls -la /boot/efi/EFI/OC/Kexts/HybridPM.kext/Contents/MacOS/ /boot/efi/EFI/OC/Kexts/HybridPM.kext.bak/Contents/MacOS/ 2>&1
sha256sum /boot/efi/EFI/OC/Kexts/HybridPM.kext/Contents/MacOS/HybridPM /boot/efi/EFI/OC/Kexts/HybridPM.kext.bak/Contents/MacOS/HybridPM 2>&1
sync
echo DONE
chmod 666 "$OUT"
