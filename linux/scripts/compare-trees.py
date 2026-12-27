#!/usr/bin/env python3
import os, hashlib, sys

BS = "/home/wangyu/src/hp-xegfx/work/bs-7z/macOS Base System"
PT = "/home/wangyu/src/hp-xegfx/work/p2tree"

size_diff = []
content_diff = []
missing = []
skipped_zero = 0
ok = 0
bytes_to_fix = 0

def sha256_file(f):
    h = hashlib.sha256()
    with open(f, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    return h.digest()

for root, dirs, files in os.walk(BS, topdown=True):
    for name in files:
        bp = os.path.join(root, name)
        if os.path.islink(bp):
            continue
        if not os.path.isfile(bp):
            continue
        rel = os.path.relpath(bp, BS)
        if rel.startswith("Install macOS Tahoe.app") or rel.startswith("[HFS+ Private Data]"):
            continue
        pp = os.path.join(PT, rel)
        try:
            st_p = os.lstat(pp)
        except OSError:
            missing.append(rel)
            continue
        import stat as st_mod
        if st_mod.S_ISLNK(st_p.st_mode):
            missing.append(rel + " (is-link)")
            continue
        bs = os.path.getsize(bp)
        ps = st_p.st_size
        if bs == 0 and ps > 0:
            skipped_zero += 1
            continue
        if bs != ps:
            size_diff.append((rel, bs, ps))
            bytes_to_fix += bs
            continue
        if sha256_file(bp) != sha256_file(pp):
            content_diff.append((rel, bs))
            bytes_to_fix += bs
        else:
            ok += 1

size_diff.sort(key=lambda t: -t[1])
content_diff.sort(key=lambda t: -t[1])
print(f"ok={ok}")
print(f"size_diff={len(size_diff)}  content_diff={len(content_diff)}  missing={len(missing)}  skipped_zero={skipped_zero}")
print(f"bytes_to_fix={bytes_to_fix} ({bytes_to_fix/1073741824:.2f} GiB)")
print("--- top size_diff ---")
for rel, b, p in size_diff[:15]:
    print(f"  {b} vs {p}  {rel}")
print("--- top content_diff ---")
for rel, b in content_diff[:15]:
    print(f"  {b}  {rel}")
print("--- missing sample ---")
for rel in missing[:10]:
    print(f"  {rel}")
with open("/tmp/fixlist.txt", "w") as f:
    for rel, *_ in size_diff:
        f.write(rel + "\n")
    for rel, *_ in content_diff:
        f.write(rel + "\n")
print(f"fixlist written: {len(size_diff)+len(content_diff)} files")
