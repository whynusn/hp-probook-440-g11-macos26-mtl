#!/usr/bin/env python3
"""List OEM SSDT top-level Scopes whose target is a conditional device in the DSDT."""
import glob
import re
import sys

def strip(line):
    out = []
    i = 0
    in_str = False
    while i < len(line):
        if in_str:
            if line[i] == '\\' and i + 1 < len(line):
                i += 2
                continue
            if line[i] == '"':
                in_str = False
            i += 1
            continue
        if line[i] == '"':
            in_str = True
            i += 1
            continue
        if line.startswith('/*', i):
            j = line.find('*/', i + 2)
            if j == -1:
                break
            i = j + 2
            continue
        if line.startswith('//', i):
            break
        out.append(line[i])
        i += 1
    return ''.join(out)


HEADER_RE = re.compile(r'^(Device|Scope|Method|Processor|ThermalZone|PowerResource)\s*\(([^)]*)\)')


class cfs:
    strip = staticmethod(strip)
    HEADER_RE = HEADER_RE


def parse(path):
    lines = open(path, encoding='utf-8', errors='replace').read().splitlines()
    stack = []
    depth = 0
    pending = None
    devices = {}
    scopes = []
    for i, raw in enumerate(lines):
        n = i + 1
        code = cfs.strip(raw).strip()
        if not code:
            continue
        m = cfs.HEADER_RE.match(code)
        if m:
            pending = (m.group(1), m.group(2).strip())
        elif re.match(r'^(If|ElseIf|Else|Switch|While|For)\b', code):
            pending = (code.split('(')[0].strip(), '')
        opens = code.count('{')
        closes = code.count('}')
        if opens:
            if m:
                stack.append((m.group(1), m.group(2).strip()))
            elif pending and code.startswith('{'):
                stack.append(pending)
            elif re.match(r'^(If|ElseIf|Else|Switch|While|For)\b', code):
                stack.append((code.split('(')[0].strip(), ''))
            else:
                stack.append(('{', ''))
            pending = None
            if stack and stack[-1][0] in ('Device', 'Scope'):
                kind, name = stack[-1]
                cond = any(k in ('If', 'ElseIf', 'Else') for k, _ in stack[:-1])
                parts = []
                for k, nm in stack:
                    if k in ('Device', 'Scope'):
                        nm = nm.lstrip('\\')
                        if parts and not nm.startswith(parts[-1] + '.') and nm != parts[-1]:
                            parts.append(nm)
                        elif not parts:
                            parts.append(nm)
                full = '.'.join(parts)
                if kind == 'Device':
                    devices.setdefault(full, []).append((n, cond))
                else:
                    scopes.append((n, full, cond, len(stack)))
        depth += opens - closes
        while len(stack) > depth and stack:
            stack.pop()
    return devices, scopes


devs, _ = parse(sys.argv[1])
cond = {k for k, v in devs.items() if all(c for _, c in v)}
print('conditional devices:', len(cond))
for f in sorted(glob.glob(sys.argv[2])):
    txt = open(f, encoding='utf-8', errors='replace').read().splitlines()
    hits = []
    for i, l in enumerate(txt):
        m = re.match(r'^    Scope \(([^)]+)\)', l)
        if m:
            t = m.group(1).lstrip('\\').replace('_SB_.', '_SB.')
            if t in cond:
                hits.append((i + 1, t))
    if hits:
        print(f, len(hits), hits[:4])
