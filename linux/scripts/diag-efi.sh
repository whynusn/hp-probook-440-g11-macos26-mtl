#!/usr/bin/env bash
# diag-efi: inspect internal EFI partition OC state (root needed: /boot/efi is fmask 0077)
OUT=/home/wangyu/src/hp-xegfx/work/diag-efi.txt
exec > >(tee "$OUT") 2>&1
echo "== /boot/efi/EFI =="
ls -la /boot/efi/EFI/ 2>&1
echo "== /boot/efi/EFI/OC =="
ls -la /boot/efi/EFI/OC/ 2>&1
echo "== Kexts =="
ls -la /boot/efi/EFI/OC/Kexts/ 2>&1
echo "== VoodooPS2Controller.kext tree =="
find /boot/efi/EFI/OC/Kexts/VoodooPS2Controller.kext -maxdepth 7 2>&1 | head -60
echo "== VoodooPS2Keyboard Info.plist stat =="
stat /boot/efi/EFI/OC/Kexts/VoodooPS2Controller.kext/Contents/PlugIns/VoodooPS2Keyboard.kext/Contents/Info.plist 2>&1
echo "== config.plist sha256 =="
sha256sum /boot/efi/EFI/OC/config.plist 2>&1
echo "== config Kernel>Add =="
python3 - <<'EOF'
import plistlib
try:
    d = plistlib.load(open('/boot/efi/EFI/OC/config.plist','rb'))
    for k in d['Kernel']['Add']:
        print(('ON ' if k['Enabled'] else 'off'), k['BundlePath'], '|', k.get('PlistPath'), '|', k.get('ExecutablePath'))
except Exception as e:
    print("ERR", e)
EOF
echo "== boot-args =="
python3 - <<'EOF'
import plistlib
try:
    d = plistlib.load(open('/boot/efi/EFI/OC/config.plist','rb'))
    print(d['NVRAM']['Add']['7C436110-AB2A-4BBB-A880-FE41995C9F82'].get('boot-args'))
except Exception as e:
    print("ERR", e)
EOF
echo DONE
chmod 666 "$OUT"
