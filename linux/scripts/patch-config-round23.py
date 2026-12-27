#!/usr/bin/env python3
"""Round 23: add SSDT-DISP + enable UEFIGraphicsFB (firmware-framebuffer display path)."""
import plistlib

CFG = "/home/wangyu/src/hp-xegfx/efi-min/EFI/OC/config.plist"
with open(CFG, "rb") as f:
    c = plistlib.load(f)

acpi = c["ACPI"]["Add"]
if not any(a.get("Path") == "SSDT-DISP.aml" for a in acpi):
    acpi.append({
        "Comment": "SSDT-DISP: ACPI device _HID display - anchor for UEFIGraphicsFB/IONDRVFramebuffer firmware-framebuffer path",
        "Enabled": True,
        "Path": "SSDT-DISP.aml",
    })

ka = c["Kernel"]["Add"]
if not any(k.get("BundlePath") == "UEFIGraphicsFB.kext" for k in ka):
    ka.append({
        "Arch": "x86_64",
        "BundlePath": "UEFIGraphicsFB.kext",
        "Comment": "firmware framebuffer as IOPlatformDevice display; supplies PE_state.video to IONDRVFramebuffer",
        "Enabled": True,
        "ExecutablePath": "Contents/MacOS/UEFIGraphicsFB",
        "MaxKernel": "",
        "MinKernel": "",
        "PlistPath": "Contents/Info.plist",
    })

with open(CFG, "wb") as f:
    plistlib.dump(c, f)
print("ACPI Add tail:", [(a.get("Path"), a.get("Enabled")) for a in acpi[-4:]])
print("kext added:", [k.get("BundlePath") for k in ka if k.get("BundlePath") == "UEFIGraphicsFB.kext"])
