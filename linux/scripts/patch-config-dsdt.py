#!/usr/bin/env python3
"""Add the patched DSDT, drop PLT_RTD3/HP_XHC_P, disable UEFIGraphicsFB."""
import plistlib
import shutil
import sys

path = sys.argv[1]
shutil.copy2(path, path + '.bak-before-dsdt')
with open(path, 'rb') as f:
    p = plistlib.load(f)

acpi = p['ACPI']

# 1. DSDT replacement
add = acpi['Add']
if not any(x.get('Path') == 'DSDT.aml' for x in add):
    add.insert(0, {
        'Comment': 'HP 8C84 patched DSDT: forward Scopes deferred (If One), PCHS guards unwrapped, static PC00._CRS, XHCI DVID checks skipped, PU2C/PU3C/IMxx/OSYS',
        'Enabled': True,
        'Path': 'DSDT.aml',
    })

# 2. Drop OEM SSDTs that reference USB ports created in module-level code
dele = acpi['Delete']
for sig, tid, length, comment in [
    (b'SSDT', b'PLT_RTD3', 126806, 'Drop OEM PLT_RTD3: Scope into XHCI.RHUB.HS01 (created in module-level code), table load fails'),
    (b'SSDT', b'HP_XHC_P', 1855, 'Drop OEM HP_XHC_P: USB port properties, references HS01 namespace'),
]:
    if not any(x.get('OemTableId') == tid for x in dele):
        dele.append({
            'All': False,
            'Comment': comment,
            'Enabled': True,
            'OemTableId': tid,
            'TableLength': length,
            'TableSignature': sig,
        })

# 3. Disable UEFIGraphicsFB on Tahoe (as in the working HP 440 G11 config)
for k in p['Kernel']['Add']:
    if k.get('BundlePath') == 'UEFIGraphicsFB.kext':
        k['Enabled'] = False
        k['Comment'] = 'Disabled on Tahoe (HP 440 G11 does the same); boot framebuffer is used instead'

with open(path, 'wb') as f:
    plistlib.dump(p, f, sort_keys=False)
print('patched', path)
