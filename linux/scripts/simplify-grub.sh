#!/usr/bin/env bash
# simplify-grub: single flat GRUB menu (CachyOS / Windows / macOS), OC picker off
set -e
OUT=/home/wangyu/src/hp-xegfx/work/grub-simplify.txt
exec > >(tee "$OUT") 2>&1

echo "== backups =="
cp -n /etc/grub.d/10_linux /etc/grub.d/10_linux.bak-orig 2>/dev/null || true
cp -n /etc/default/grub /etc/default/grub.bak-orig 2>/dev/null || true

echo "== disable junk generators =="
chmod -x /etc/grub.d/31_efi_bootnext 2>/dev/null || true
chmod -x /etc/grub.d/41_snapshots-btrfs 2>/dev/null || true
chmod -x /etc/grub.d/30_uefi-firmware 2>/dev/null || true
ls -la /etc/grub.d/ | grep -E '31_efi|41_snap|30_uefi'

echo "== patch 10_linux: skip advanced submenu when GRUB_DISABLE_ADVANCED=1 =="
python3 - <<'EOF'
p = '/etc/grub.d/10_linux'
lines = open(p).read().split('\n')
if any('GRUB_DISABLE_ADVANCED' in l for l in lines):
    print('already patched')
else:
    i = j = k = m = None
    for idx, l in enumerate(lines):
        if l.startswith('  if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xtrue ]; then'):
            i = idx; break
    for idx in range(i, len(lines)):
        if lines[idx].strip().startswith('submenu_indentation="$grub_tab"'):
            j = idx; break
    for idx in range(j, len(lines)):
        if lines[idx].strip() == 'is_top_level=false':
            k = idx; break
    for idx in range(k, len(lines)):
        if 'linux_entry "${OS}" "${version}" advanced' in lines[idx]:
            m = idx; break
    print('indices', i, j, k, m)
    if None in (i, j, k, m):
        raise SystemExit('patch anchors not found')
    lines.insert(m+2, '  fi')
    lines.insert(m, '  if [ "x${GRUB_DISABLE_ADVANCED:-0}" != "x1" ]; then')
    lines.insert(k+1, '    fi')
    lines.insert(j, '    if [ "x${GRUB_DISABLE_ADVANCED:-0}" != "x1" ]; then')
    open(p, 'w').write('\n'.join(lines))
    print('patched')
EOF
sh -n /etc/grub.d/10_linux && echo "10_linux syntax OK"

echo "== set GRUB_DISABLE_ADVANCED=1 =="
grep -q '^GRUB_DISABLE_ADVANCED=' /etc/default/grub || echo 'GRUB_DISABLE_ADVANCED=1' >> /etc/default/grub
grep -n 'GRUB_DISABLE_ADVANCED' /etc/default/grub

echo "== regenerate grub.cfg to temp =="
grub-mkconfig -o /tmp/grub.cfg.new 2>&1 | tail -4
echo "== menu entries in new grub.cfg =="
grep -n -E '^\s*(menuentry|submenu)' /tmp/grub.cfg.new

echo "== install new grub.cfg =="
cp /tmp/grub.cfg.new /boot/grub/grub.cfg
chmod 600 /boot/grub/grub.cfg

echo "== OC config: ShowPicker=false, Timeout=0 =="
python3 - <<'EOF'
import plistlib
p = '/boot/efi/EFI/OC/config.plist'
d = plistlib.load(open(p, 'rb'))
b = d['Misc']['Boot']
print('before:', b.get('ShowPicker'), b.get('Timeout'))
b['ShowPicker'] = False
b['Timeout'] = 0
plistlib.dump(d, open(p, 'wb'), fmt=plistlib.FMT_XML, sort_keys=False)
d2 = plistlib.load(open(p, 'rb'))
print('after:', d2['Misc']['Boot'].get('ShowPicker'), d2['Misc']['Boot'].get('Timeout'))
EOF
sync
echo DONE
chmod 666 "$OUT"
