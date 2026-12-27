#!/usr/bin/env python3
"""Patch the official 0.1.8 NMXAccel binary: kSurfGpuWaitMs 100 -> 800 ms.

The 440 build of NMXAccel.kext carries an 800 ms surface wait (kSurfGpuWaitMs) instead of the
upstream 100 ms, so the first cold-boot Liquid Glass lock screen does not time out while the GPU
pipeline is still compiling (debug.nmxaccel_mark_timeouts stays 0).

In the 0.1.8 x86_64 binary the constant is the `mov edi, 0x64` right after the local buffer setup
at file offset 0x13e8c (unique byte pattern below). This script replaces it with `mov edi, 0x320`
and leaves everything else untouched. Re-sign the kext afterwards (codesign -f -s -).

Usage: python3 patch-800ms.py <path/to/NMXAccel.kext/Contents/MacOS/NMXAccel>
"""
import sys

PATTERN = bytes.fromhex("48c745b800000000488d55b8bf64000000be40420f00")
PATCHED = bytes.fromhex("48c745b800000000488d55b8bf20030000be40420f00")


def main() -> int:
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    path = sys.argv[1]
    data = bytearray(open(path, "rb").read())
    hits = []
    i = 0
    while True:
        j = data.find(PATTERN, i)
        if j < 0:
            break
        hits.append(j)
        i = j + 1
    if len(hits) == 1:
        data[hits[0]:hits[0] + len(PATTERN)] = PATCHED
        open(path, "wb").write(data)
        print(f"patched kSurfGpuWaitMs 100 -> 800 ms at 0x{hits[0]:x}")
        return 0
    if len(hits) == 0 and data.find(PATCHED) >= 0:
        print("already patched (800 ms)")
        return 0
    print(f"unexpected pattern hits: {[hex(x) for x in hits]}", file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main())
