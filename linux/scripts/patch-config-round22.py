#!/usr/bin/env python3
"""Round 22: strip all IntelXe/IntelXeFB/graphics boot-args -> pure vanilla display path
(exact 440-InstallOnly equivalent for the graphics side)."""
import plistlib, sys

CFG = "/home/wangyu/src/hp-xegfx/efi-min/EFI/OC/config.plist"
with open(CFG, "rb") as f:
    c = plistlib.load(f)

# 1. Disable IntelXe, drop IntelXeFB
ka = c["Kernel"]["Add"]
out = []
for k in ka:
    b = k.get("BundlePath", "")
    if b == "IntelXeFB.kext":
        continue  # remove entirely: prelink fails with Invalid Parameter anyway
    if b == "IntelXe.kext":
        k["Enabled"] = False
    out.append(k)
c["Kernel"]["Add"] = out

# 2. Boot-args: drop every -intelxe* / intelxe* token
GUIDS = ["7C4368EF-662C-4B61-B190-17FBDEB37B14", "7C436110-AB2A-4BBB-A880-FE41995C9F82"]
for g in GUIDS:
    if g in c["NVRAM"]["Add"] and "boot-args" in c["NVRAM"]["Add"][g]:
        ba = c["NVRAM"]["Add"][g]
        break
else:
    sys.exit("no boot-args GUID found")
args = ba["boot-args"].split()
keep = [a for a in args if not a.lower().startswith(("-intelxe", "intelxe"))]
ba["boot-args"] = " ".join(keep)
print("new boot-args:", ba["boot-args"])
print("intelxe entries:", [(k.get("BundlePath"), k.get("Enabled")) for k in c["Kernel"]["Add"] if "ntel" in k.get("BundlePath", "")])

with open(CFG, "wb") as f:
    plistlib.dump(c, f)
print("written", CFG)
