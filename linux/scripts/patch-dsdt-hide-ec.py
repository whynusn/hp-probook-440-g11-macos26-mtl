#!/usr/bin/env python3
"""Hide the OEM EC0 device from macOS in the patched DSDT.

Why: AppleACPIEC attaches to EC0 (PNP0C09) and fails every >1-byte EC field
access with AE_BAD_PARAMETER (ECEnabler's hook did not take effect on this
boot). The failed transactions appear to wedge the HP EC's command interface,
which the i8042/PS2 keyboard shares - boot freezes right after ApplePS2Controller
publishes and the keyboard is dead (Caps Lock LED does not toggle).

For the install stage we hide EC0 under Darwin (XSTA keeps the original value
for other OSes) so no ACPI EC driver touches the EC. Battery/thermal EC features
are offline until the EC access issue is fixed properly.

Usage: patch-dsdt-hide-ec.py DSDT-fixed.dsl  (edits in place)
"""
import sys

MARK = "Device (EC0)"

OLD = """            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }"""

NEW = """            Method (XSTA, 0, NotSerialized)  // _STA: Status (renamed for Darwin hide)
            {
                Return (0x0F)
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status (EC0 hidden under Darwin)
            {
                If (_OSI ("Darwin"))
                {
                    Return (Zero)
                }

                Return (XSTA ())
            }"""


def main() -> None:
    path = sys.argv[1]
    text = open(path).read()

    start = text.find(MARK)
    if start < 0:
        sys.exit("Device (EC0) not found")
    if text.find(MARK, start + 1) >= 0:
        sys.exit("multiple Device (EC0) occurrences")

    idx = text.find(OLD, start)
    if idx < 0 or idx - start > 2000:
        sys.exit("EC0 _STA block not found next to Device (EC0)")

    text = text[:idx] + NEW + text[idx + len(OLD):]
    open(path, "w").write(text)
    print("EC0 hidden under Darwin (XSTA + _STA override) in", path)


if __name__ == "__main__":
    main()
