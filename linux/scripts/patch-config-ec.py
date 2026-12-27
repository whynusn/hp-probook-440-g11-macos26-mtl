import plistlib
import sys

path = sys.argv[1]
with open(path, "rb") as f:
    p = plistlib.load(f)

acpi = p["ACPI"]["Add"]
if not any(e.get("Path", "").endswith("SSDT-EC-USBX-LAPTOP.aml") for e in acpi):
    acpi.append({
        "Comment": "Fake EC ACID0001 + USBX power props",
        "Enabled": True,
        "Path": "SSDT-EC-USBX-LAPTOP.aml",
    })

nv = p["NVRAM"]["Add"]["7C436110-AB2A-4BBB-A880-FE41995C9F82"]
nv["prev-lang:kbd"] = "zh-Hans:252".encode()
nv["run-efi-updater"] = "No"

with open(path, "wb") as f:
    plistlib.dump(p, f, sort_keys=True)
print("updated", path)
