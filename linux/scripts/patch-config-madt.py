#!/usr/bin/env python3
import plistlib
import sys

for p in sys.argv[1:]:
    c = plistlib.load(open(p, 'rb'))
    add = c['ACPI']['Add']
    if not any(a['Path'] == 'APIC-HP-8C84.aml' for a in add):
        add.append({
            'Comment': 'HP MADT: 48 Type0, 18 enabled, ProcessorId 0 = real boot APIC 32 (OEM 8C84 table is 856 bytes, all type 9 x2APIC; XNU counts only type 0)',
            'Enabled': True,
            'Path': 'APIC-HP-8C84.aml',
        })
    dele = c['ACPI']['Delete']
    if not any(d['TableSignature'] == b'APIC' for d in dele):
        dele.append({
            'All': False,
            'Comment': 'Drop OEM HP MADT (8C84, 856 bytes, all type 9 x2APIC); replaced by APIC-HP-8C84.aml',
            'Enabled': True,
            'OemTableId': b'8C84    ',
            'TableLength': 856,
            'TableSignature': b'APIC',
        })
    open(p, 'wb').write(plistlib.dumps(c, sort_keys=True))
    print('updated', p)
    print('  Add:', [a['Path'] for a in c['ACPI']['Add']])
    print('  Delete:', [(d['TableSignature'], d['OemTableId'], d['TableLength'], d['All']) for d in c['ACPI']['Delete']])
