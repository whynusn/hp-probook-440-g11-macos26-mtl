#!/usr/bin/env python3
"""Check top-level Scope() targets in a DSL against devices defined inside If blocks."""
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


def main():
    path = sys.argv[1]
    lines = open(path, encoding='utf-8', errors='replace').read().splitlines()
    stack = []
    depth = 0
    pending = None
    devices = {}   # full path -> list of (line, conditional)
    scopes = []    # (line, path, conditional)
    for i, raw in enumerate(lines):
        n = i + 1
        code = strip(raw).strip()
        if not code:
            continue
        m = HEADER_RE.match(code)
        if m:
            pending = (m.group(1), m.group(2).strip())
        elif re.match(r'^(If|ElseIf|Else|Switch|While|For)\b', code):
            pending = (code.split('(')[0].strip(), '')
        opens = code.count('{')
        closes = code.count('}')
        if opens:
            if m:
                kind, name = m.group(1), m.group(2).strip()
                stack.append((kind, name))
            elif pending and code.startswith('{'):
                stack.append(pending)
            elif re.match(r'^(If|ElseIf|Else|Switch|While|For)\b', code):
                stack.append((code.split('(')[0].strip(), ''))
            else:
                stack.append(('{', ''))
            pending = None
            # record device/scope
            if stack and stack[-1][0] in ('Device', 'Scope'):
                kind, name = stack[-1]
                cond = any(k in ('If', 'ElseIf', 'Else') for k, _ in stack[:-1])
                # build path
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
    # top-level scopes (depth 1) whose target is a device defined only conditionally
    print('devices:', len(devices), 'scopes:', len(scopes))
    for n, full, cond, lvl in scopes:
        if lvl != 2:
            continue
        # normalize: strip leading _SB_ etc? paths are as written
        target = full
        # find matching device path: try exact, then with _SB_ prefix
        cands = [target, target.replace('_SB.', '_SB_.'), target.replace('_SB.PC00', '_SB_.PC00')]
        found = None
        for c in cands:
            if c in devices:
                found = c
                break
        if found is None:
            # try suffix match
            for d in devices:
                if d.endswith(target) or d.replace('_SB_.', '_SB.') == target:
                    found = d
                    break
        if found is None:
            print('  scope line %d -> %s : TARGET NOT FOUND' % (n, full))
        elif all(c for _, c in devices[found]):
            print('  scope line %d -> %s : target only conditional (lines %s)' % (n, full, [l for l, _ in devices[found]]))


if __name__ == '__main__':
    main()
