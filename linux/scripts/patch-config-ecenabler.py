import plistlib
import sys

path = sys.argv[1]
with open(path, "rb") as f:
    p = plistlib.load(f)

# Kernel > Add: insert ECEnabler right after VirtualSMC (mirrors 440 G11 proven entry)
add = p["Kernel"]["Add"]
if not any(e.get("BundlePath") == "ECEnabler.kext" for e in add):
    entry = {
        "Arch": "x86_64",
        "BundlePath": "ECEnabler.kext",
        "Comment": "Fix multi-byte EC field accesses (AppleACPIEC rejects >1 byte)",
        "Enabled": True,
        "ExecutablePath": "Contents/MacOS/ECEnabler",
        "MaxKernel": "",
        "MinKernel": "",
        "PlistPath": "Contents/Info.plist",
    }
    idx = next(i for i, e in enumerate(add) if e.get("BundlePath") == "VirtualSMC.kext")
    add.insert(idx + 1, entry)

q = p["UEFI"]["Quirks"]
q["UnblockFsConnect"] = True
q["EnableVectorAcceleration"] = True

with open(path, "wb") as f:
    plistlib.dump(p, f, sort_keys=True)
print("updated", path)
