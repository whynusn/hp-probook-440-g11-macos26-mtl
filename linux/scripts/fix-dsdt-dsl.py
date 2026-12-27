#!/usr/bin/env python3
"""Fix the iasl-disassembly artifacts in the patched DSDT DSL so it compiles.

- Rewrites the malformed Switch block in EC00 (iasl disassembler bug with
  Switch/Case + ElseIf chains).
- Replaces ^^PC00.LPCB.EC0.xxx references (iasl compiler resolves ^^ from the
  method's parent scope, the runtime resolves it from the method node) with
  absolute \_SB.PC00.LPCB.EC0.xxx paths.
- Adds External declarations for forward-referenced objects.
"""
import re
import sys

SRC = sys.argv[1] if len(sys.argv) > 1 else 'DSDT-patched.dsl'
DST = sys.argv[2] if len(sys.argv) > 2 else 'DSDT-fixed.dsl'

text = open(SRC, encoding='utf-8').read()

# 0. Unwrap the C2 If (One) wrappers: the targets (HDAS, I2C0, I2C1) are now
#    unconditional because C3 removed the If ((PCHS != 0x04)) guards, so the
#    forward Scopes can run in the namespace pass and SSDT-25 (INTTPL) can
#    resolve _SB.PC00.I2C1.TPL0.
lines = text.splitlines()
out = []
i = 0
unwrapped = 0
while i < len(lines):
    if lines[i].strip() == 'If (One) // deferred: target defined in a module-level If':
        # lines[i+1] is '    {', then the Scope block, then the closing '    }'
        depth = 0
        j = i + 1
        while j < len(lines):
            depth += lines[j].count('{') - lines[j].count('}')
            if depth == 0:
                break
            j += 1
        # drop lines[i] (If), lines[i+1] ('{'), and lines[j] (closing '}')
        out.extend(lines[i + 2:j])
        unwrapped += 1
        i = j + 1
        continue
    out.append(lines[i])
    i += 1
text = '\n'.join(out) + '\n'
print('unwrapped If (One) wrappers:', unwrapped)

# 1. EC00 Switch block
bad = """                        Case (0x48)
                        {
                            ElseIf ((_T_1 == 0x56))
                                {
                                    Local2 = GBBD (Arg3)
                                }, ElseIf ((_T_1 == 0x5E))
                                {
                                    Local2 = GTMD ()
                                }, Else
                                {
                                    Local2 = Package (0x01)
                                        {
                                            0x04
                                        }
                                }, EC01 (Local2)
                        }
"""
good = """                        Case (0x48)
                        {
                            Local2 = EC01 (Local2)
                        }
                        Case (0x56)
                        {
                            Local2 = GBBD (Arg3)
                        }
                        Case (0x5E)
                        {
                            Local2 = GTMD ()
                        }
                        Default
                        {
                            Local2 = Package (0x01)
                                {
                                    0x04
                                }
                        }
"""
if bad not in text:
    print('ERROR: EC00 Switch block not found', file=sys.stderr)
    sys.exit(1)
text = text.replace(bad, good, 1)

# 2. ^^PC00.LPCB.EC0. -> \_SB.PC00.LPCB.EC0.
n = text.count('^^PC00.LPCB.EC0.')
text = text.replace('^^PC00.LPCB.EC0.', '\\_SB.PC00.LPCB.EC0.')
print('replaced ^^PC00.LPCB.EC0. occurrences:', n)

# 3. Externals for forward references
ext = [
    ('\\GSWS', 'MethodObj'),
    ('\\_SB.WMIB.AQWR', 'MethodObj'),
    ('\\_SB.WMIB.RLWR', 'MethodObj'),
    ('\\_SB.NBTI', 'PkgObj'),
    ('\\_SB.BT0P', 'IntObj'),
    ('\\_SB.E58B', 'MethodObj'),
    ('\\_SB.WMIV.GVWE', 'MethodObj'),
    ('\\_SB.WMIV.EC01', 'MethodObj'),
    ('\\_TZ.CTCT', 'MethodObj'),
    ('\\_TZ.GFSD', 'MethodObj'),
    ('\\_TZ.GFVE', 'MethodObj'),
    ('\\_TZ.GTFV', 'MethodObj'),
    ('\\_TZ.GCGC', 'MethodObj'),
    ('\\PCTT', 'FieldUnitObj'),
]
lines = text.splitlines()
last_ext = 0
for i, l in enumerate(lines[:2000]):
    if l.strip().startswith('External ('):
        last_ext = i + 1
ins = ['    External (%s, %s) // forward reference' % (name, typ) for name, typ in ext]
lines[last_ext:last_ext] = ins
text = '\n'.join(lines) + '\n'

open(DST, 'w', encoding='utf-8').write(text)
print('wrote', DST, 'lines', len(lines))
