#!/usr/bin/env python3
"""Print the enclosing Device/Scope/Method path for given DSL line numbers."""
import re
import sys


def strip_comments_and_strings(line):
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
    targets = sorted(int(x) for x in sys.argv[2:])
    lines = open(path, encoding='utf-8', errors='replace').read().splitlines()
    stack = []
    depth = 0
    ti = 0
    pending = None
    for i, raw in enumerate(lines):
        n = i + 1
        while ti < len(targets) and targets[ti] == n:
            print(n, raw.strip()[:60], '=>', ' / '.join(stack))
            ti += 1
        code = strip_comments_and_strings(raw).strip()
        if not code:
            continue
        m = HEADER_RE.match(code)
        if m:
            pending = m.group(1) + ' ' + m.group(2)
        elif re.match(r'^(If|ElseIf|Else|Switch|While|For)\b', code):
            pending = code.split('(')[0].strip()
        opens = code.count('{')
        closes = code.count('}')
        if opens:
            if m:
                stack.append(m.group(1) + ' ' + m.group(2))
            elif pending and code.startswith('{'):
                stack.append(pending)
            elif re.match(r'^(If|ElseIf|Else|Switch|While|For)\b', code):
                stack.append(code.split('(')[0].strip())
            else:
                stack.append('{')
            pending = None
        depth += opens - closes
        while len(stack) > depth and stack:
            stack.pop()


if __name__ == '__main__':
    main()
