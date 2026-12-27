#!/usr/bin/env bash
# fix-efi-fsck2: restore the second FSCK0000.000 in VoodooI2C.kext/Contents/PlugIns
OUT=/home/wangyu/src/hp-xegfx/work/fix-efi2.txt
exec > >(tee "$OUT") 2>&1
P=/boot/efi/EFI/OC/Kexts/VoodooI2C.kext/Contents/PlugIns
echo "== internal PlugIns =="
ls -la "$P"
echo "== FSCK dir Info.plist id =="
python3 - <<'EOF'
import plistlib, glob
for f in glob.glob('/boot/efi/EFI/OC/Kexts/VoodooI2C.kext/Contents/PlugIns/FSCK0000.000/Contents/Info.plist'):
    try:
        d = plistlib.load(open(f,'rb'))
        print(f, '->', d.get('CFBundleIdentifier'))
    except Exception as e:
        print('ERR', e)
EOF
echo "== rename by bundle id =="
python3 - <<'EOF'
import plistlib, os, shutil
base = '/boot/efi/EFI/OC/Kexts/VoodooI2C.kext/Contents/PlugIns'
src = os.path.join(base, 'FSCK0000.000')
if os.path.isdir(src):
    info = os.path.join(src, 'Contents', 'Info.plist')
    bid = plistlib.load(open(info,'rb')).get('CFBundleIdentifier','')
    m = {'com.alexandred.VoodooI2CServices':'VoodooI2CServices.kext',
         'com.alexandred.VoodooGPIO':'VoodooGPIO.kext',
         'com.alexandred.VoodooInput':'VoodooInput.kext'}
    name = m.get(bid)
    print('bundle id:', bid, '-> name:', name)
    if name and not os.path.exists(os.path.join(base, name)):
        os.rename(src, os.path.join(base, name))
        print('renamed to', name)
    else:
        print('no rename (unknown id or target exists)')
EOF
echo "== after =="
ls -la "$P"
echo "== remaining FSCK entries =="
find /boot/efi -iname 'FSCK*' 2>/dev/null
echo "== sanity: all Kernel>Add kext plists exist? =="
python3 - <<'EOF'
import plistlib, os
d = plistlib.load(open('/boot/efi/EFI/OC/config.plist','rb'))
base = '/boot/efi/EFI/OC/Kexts'
for k in d['Kernel']['Add']:
    if not k['Enabled']: continue
    bp = os.path.join(base, k['BundlePath'])
    pp = os.path.join(bp, k['PlistPath'])
    ep = os.path.join(bp, k['ExecutablePath']) if k.get('ExecutablePath') else None
    ok = os.path.isfile(pp) and (ep is None or os.path.isfile(ep))
    print(('OK ' if ok else 'MISSING '), k['BundlePath'])
EOF
sync
echo DONE
chmod 666 "$OUT"
