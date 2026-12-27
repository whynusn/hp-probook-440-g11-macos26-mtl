#!/usr/bin/env python3
"""Add External() declarations for forward references in an iasl-decompiled DSDT.

iasl's compiler is single-pass: a method that references an object defined later
in the table fails with 6161/6084 unless the object is declared External.
The disassembler resolves the paths (comments like /* \\_SB_.PC00.LPCB.EC0_.FBGI */),
so we collect the missing names from the compile errors and add Externals.
"""
import re
import subprocess
import sys

IASL = '/home/wangyu/src/tools/acpica-20260408/generate/unix/bin/iasl'


def build_defs(lines):
    """Map absolute path -> (kind, argcount) for every definition in the DSDT."""
    defs = {}
    stack = []  # (indent, name)
    for i, l in enumerate(lines):
        s = l.strip()
        if not s or s.startswith('/*') or s.startswith('*') or s.startswith('//'):
            continue
        ind = len(l) - len(l.lstrip())
        while stack and stack[-1][0] >= ind:
            stack.pop()
        m = re.match(r'(Scope|Device|Method|Processor|ThermalZone|PowerResource)\s*\(([^,)]+)', s)
        if m:
            kind, name = m.group(1), m.group(2).strip()
            if kind == 'Scope':
                path = name if name.startswith('\\') else '\\' + '.'.join([x[1] for x in stack] + [name])
                stack.append((ind, name))
                continue
            parent = '\\' + '.'.join(x[1] for x in stack) if stack else '\\'
            path = (parent.rstrip('\\') + '.' + name) if parent != '\\' else '\\' + name
            if kind == 'Method':
                args = re.match(r'Method\s*\([^,]+,\s*(\d+)', s)
                defs[path] = ('MethodObj', int(args.group(1)) if args else 0)
            elif kind == 'Device':
                defs[path] = ('DeviceObj', None)
            elif kind == 'Processor':
                defs[path] = ('ProcessorObj', None)
            elif kind == 'ThermalZone':
                defs[path] = ('ThermalZoneObj', None)
            elif kind == 'PowerResource':
                defs[path] = ('PowerResObj', None)
            stack.append((ind, name))
            continue
        m = re.match(r'Name\s*\(([^,]+),', s)
        if m:
            parent = '\\' + '.'.join(x[1] for x in stack) if stack else '\\'
            path = (parent.rstrip('\\') + '.' + m.group(1).strip()) if parent != '\\' else '\\' + m.group(1).strip()
            defs[path] = ('UnknownObj', None)
            continue
        m = re.match(r'OperationRegion\s*\(([^,]+),', s)
        if m:
            parent = '\\' + '.'.join(x[1] for x in stack) if stack else '\\'
            path = (parent.rstrip('\\') + '.' + m.group(1).strip()) if parent != '\\' else '\\' + m.group(1).strip()
            defs[path] = ('OpRegionObj', None)
            continue
        m = re.match(r'Field\s*\(', s)
        if m:
            # field entries until closing brace at same indent
            j = i + 1
            while j < len(lines):
                t = lines[j]
                if t.strip() == '}':
                    break
                fm = re.match(r'\s*([A-Za-z_][A-Za-z0-9_]{0,3})\s*,', t)
                if fm:
                    parent = '\\' + '.'.join(x[1] for x in stack) if stack else '\\'
                    path = (parent.rstrip('\\') + '.' + fm.group(1)) if parent != '\\' else '\\' + fm.group(1)
                    defs[path] = ('FieldUnitObj', None)
                j += 1
            continue
    return defs


def main(path):
    lines = open(path).read().split('\n')
    defs = build_defs(lines)
    # find existing externals
    have = set()
    for l in lines:
        m = re.match(r'\s*External\s*\(\s*([\\^A-Za-z0-9_.]+)', l)
        if m:
            have.add(m.group(1))
    # compile and collect errors
    r = subprocess.run([IASL, path], capture_output=True, text=True)
    errs = r.stdout + r.stderr
    missing = []
    for m in re.finditer(r'Error\s+(6161|6084|6085|6163)\b.*?\(([^()]+)\)\s*$', errs, re.M):
        name = m.group(2).strip()
        if name not in missing:
            missing.append(name)
    # also parse "Object does not exist (NAME)" without parens at end
    for m in re.finditer(r'Error\s+6084\s+-\s+Object does not exist\s+\^\s+\(([^()]+)\)', errs):
        name = m.group(1).strip()
        if name not in missing:
            missing.append(name)
    added = []
    for name in missing:
        # resolve to absolute path
        if name.startswith('\\'):
            p = name
        elif name.startswith('^'):
            # use the comment on the same line if present
            p = None
            for l in lines:
                if name in l and '/*' in l:
                    cm = re.search(r'/\*\s*([\\][A-Za-z0-9_.]+)\s*\*/', l)
                    if cm:
                        p = cm.group(1)
                        break
            if p is None:
                continue
        else:
            # find unique definition whose leaf matches
            leaf = name.split('.')[-1]
            cands = [k for k in defs if k.split('.')[-1].rstrip('_') == leaf.rstrip('_')]
            if len(cands) != 1:
                print('AMBIG', name, cands[:5])
                continue
            p = cands[0]
        # normalize trailing underscore on 3-char names
        key = p
        if key not in defs:
            # try with trailing underscore on segments
            parts = key.split('.')
            alt = '.'.join([x if len(x) == 4 else x + '_' for x in parts])
            if alt in defs:
                key = alt
        kind, args = defs.get(key, ('UnknownObj', None))
        ext = f'    External ({key}, {kind})' + (f'    // {args} Arguments' if kind == 'MethodObj' else '')
        if key in have:
            continue
        have.add(key)
        added.append(ext)
    if added:
        # insert after the last existing External line
        last = max(i for i, l in enumerate(lines) if re.match(r'\s*External\s*\(', l))
        lines[last + 1:last + 1] = added
        open(path, 'w').write('\n'.join(lines))
    print(f'added {len(added)} externals')
    for a in added:
        print(a)
    r = subprocess.run([IASL, path], capture_output=True, text=True)
    out = r.stdout + r.stderr
    print(out[-1500:])


if __name__ == '__main__':
    main(sys.argv[1])
