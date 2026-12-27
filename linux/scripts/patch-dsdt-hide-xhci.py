#!/usr/bin/env python3
"""Hide the PCH xHCI (PC00.XHCI, 00:14.0) from macOS in the patched DSDT.

Why: every boot freezes right after the last driver-start prints, and the USB
stack is the prime remaining suspect - Tahoe's AppleUSBXHCIPCI has no native
match for Meteor Lake xHCI (7E7D/7EC0) and a class-match personality probes
them anyway; a hung start() on the unsupported controller would freeze the
whole boot. This hides 00:14.0 under Darwin (XHCI-unsupported still maps it
for later stages; re-enable by removing this patch step).

Usage: patch-dsdt-hide-xhci.py DSDT-fixed.dsl  (edits in place)
"""
import sys

OLD = """        Device (XHCI)
        {
            Name (_ADR, 0x00140000)  // _ADR: Address
            Name (DUWS, Zero)
            Name (XU2C, Zero)"""

NEW = """        Device (XHCI)
        {
            Method (_STA, 0, NotSerialized)  // _STA: Status (XHCI hidden under Darwin)
            {
                If (_OSI ("Darwin"))
                {
                    Return (Zero)
                }

                Return (0x0F)
            }

            Name (_ADR, 0x00140000)  // _ADR: Address
            Name (DUWS, Zero)
            Name (XU2C, Zero)"""


def main() -> None:
    path = sys.argv[1]
    text = open(path).read()
    if text.count(OLD) != 1:
        sys.exit(f"expected exactly one XHCI block match, got {text.count(OLD)}")
    text = text.replace(OLD, NEW)
    open(path, "w").write(text)
    print("PC00.XHCI hidden under Darwin in", path)


if __name__ == "__main__":
    main()
