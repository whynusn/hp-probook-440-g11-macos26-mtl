#!/usr/bin/env python3
"""Round 14: align efi-min config with the 440 G11 InstallOnly (proven on 125H/7D55).

Deltas vs round 13 config:
- Kernel/Add: remove XHCI-unsupported, disable UEFIGraphicsFB, add IntelSSTDMIC,
  BrightnessKeys, VoodooI2C(+plugins), VoodooI2CHID (binaries from the 440 repo).
- Kernel/Quirks: AppleXcpmExtraMsrs -> False (440 runs 125H without it).
- Kernel/Emulate: Cpuid1Data -> Comet Lake 0x000706E5, mask FFFFFFFF (440 exact).
- boot-args: 440 install args + -v debug=0x100 kept for the console trail.
- NVRAM/Delete: mirror 440i (boot-args, csr-active-config, ... wiped each boot).
- ACPI/Add: + SSDT-AWAC, SSDT-XOSI, SSDT-GPRW (compiled for generic ACPI).
- ACPI/Patch: + _OSI->XOSI and GPRW->XPRW renames (440i exact bytes).
- Misc/Boot: LauncherOption -> Disabled (USB stick phase; 440 uses Full on disk).
- Misc/Security + UEFI/APFS: align to 440i.
Skipped on purpose (documented): Wi-Fi/BT kext set, SSDT-TPD0 (8C83 touchpad),
SSDT-dGPU-Off (no dGPU on 460), SSDT-DEEPIDLE+DeepIdleInputWake (no LPS0/LXEN
in the 8C84 DSDT), the 7E28 AppleHDAController kernel patch (MinKernel 24,
inert on Tahoe 25.x), IntelXe.kext (stays out for the install round).
"""
import plistlib
import copy

CFG = "/home/wangyu/src/hp-xegfx/efi-min/EFI/OC/config.plist"

with open(CFG, "rb") as f:
    c = plistlib.load(f)

k = c["Kernel"]

# --- Kernel > Add -----------------------------------------------------------
add = k["Add"]
add = [e for e in add if e.get("BundlePath") != "XHCI-unsupported.kext"]
for e in add:
    if e.get("BundlePath") == "UEFIGraphicsFB.kext":
        e["Enabled"] = False
        e["Comment"] = "disabled r14: never attaches (no display ACPI node); 440 install config runs without it"

def entry(path, comment):
    return {
        "Arch": "x86_64", "BundlePath": path, "Comment": comment,
        "Enabled": True, "ExecutablePath": "Contents/MacOS/" + path.split(".")[0],
        "MaxKernel": "", "MinKernel": "", "PlistPath": "Contents/Info.plist",
    }

new_adds = [
    entry("IntelSSTDMIC.kext", "r14: 440i alignment, SST DSP mic (64-bit DMA build)"),
    entry("BrightnessKeys.kext", "r14: 440i alignment"),
    entry("VoodooI2C.kext/Contents/PlugIns/VoodooInput.kext", "r14: 440i alignment"),
    entry("VoodooI2C.kext/Contents/PlugIns/VoodooI2CServices.kext", "r14: 440i alignment"),
    entry("VoodooI2C.kext/Contents/PlugIns/VoodooGPIO.kext", "r14: 440i alignment"),
    entry("VoodooI2C.kext", "r14: 440i alignment, I2C controller"),
    entry("VoodooI2CHID.kext", "r14: 440i alignment, HID over I2C touchpad"),
]
# keep 440i relative order: after SimpleHDA -> IntelSSTDMIC ...; simplest: append in order
add.extend(new_adds)
k["Add"] = add

# --- Kernel > Quirks --------------------------------------------------------
k["Quirks"]["AppleXcpmExtraMsrs"] = False

# --- Kernel > Emulate -------------------------------------------------------
k["Emulate"]["Cpuid1Data"] = bytes([0xE5, 0x06, 0x07, 0x00]) + bytes(12)
k["Emulate"]["Cpuid1Mask"] = bytes([0xFF, 0xFF, 0xFF, 0xFF]) + bytes(12)

# --- NVRAM ------------------------------------------------------------------
nv = c["NVRAM"]
nv["Add"]["7C436110-AB2A-4BBB-A880-FE41995C9F82"]["boot-args"] = (
    "keepsyms=1 -v debug=0x100 alcid=68 amfi=0x80 "
    "ipc_control_port_options=0 -xcpm_ipi -vi2c-force-polling"
)
nv["Delete"]["4D1EDE05-38C7-4A6A-9CC6-4BCCA8B38C14"] = ["DefaultBackgroundColor", "UIScale"]
nv["Delete"]["4D1FDA02-38C7-4A6A-9CC6-4BCCA8B30102"] = ["rtc-blacklist", "revcpu", "revcpuname", "revpatch"]
nv["Delete"]["7C436110-AB2A-4BBB-A880-FE41995C9F82"] = [
    "ForceDisplayRotationInEFI", "boot-args", "csr-active-config",
    "prev-lang:kbd", "bluetoothExternalDongleFailed", "bluetoothInternalControllerInfo",
]

# --- ACPI > Add -------------------------------------------------------------
acpi = c["ACPI"]
have = {e.get("Path") for e in acpi["Add"]}
for path, comment in [
    ("SSDT-AWAC.aml", "r14: 440i alignment, disable AWAC use RTC"),
    ("SSDT-XOSI.aml", "r14: 440i alignment, XOSI answer for Darwin"),
    ("SSDT-GPRW.aml", "r14: 440i alignment, instant-wake fix"),
]:
    if path not in have:
        acpi["Add"].append({
            "Comment": comment, "Enabled": True, "Path": path,
        })

# --- ACPI > Patch (440i exact) ---------------------------------------------
existing = {e.get("Comment") for e in acpi.get("Patch", [])}
patch440 = [
    {
        "Base": "", "BaseSkip": 0, "Comment": "_OSI to XOSI rename - requires SSDT-XOSI.aml",
        "Count": 0, "Enabled": True,
        "Find": plistlib.Data(b"_OSI") if hasattr(plistlib, "Data") else b"_OSI",
        "Limit": 0, "Mask": b"", "OemTableId": b"",
        "Replace": plistlib.Data(b"XOSI") if hasattr(plistlib, "Data") else b"XOSI",
        "ReplaceMask": b"", "Skip": 0, "TableLength": 0, "TableSignature": b"",
    },
    {
        "Base": "", "BaseSkip": 0, "Comment": "GPRW to XPRW rename - requires SSDT-GPRW.aml",
        "Count": 0, "Enabled": True,
        "Find": bytes.fromhex("4750525702"), "Limit": 0, "Mask": b"", "OemTableId": b"",
        "Replace": bytes.fromhex("5850525702"), "ReplaceMask": b"",
        "Skip": 0, "TableLength": 0, "TableSignature": b"",
    },
]
patch_list = acpi.get("Patch", [])
for p in patch440:
    if p["Comment"] not in existing:
        patch_list.append(p)
acpi["Patch"] = patch_list

# --- Misc -------------------------------------------------------------------
c["Misc"]["Security"]["SecureBootModel"] = "Disabled"
c["Misc"]["Security"]["DmgLoading"] = "Signed"
c["Misc"]["Security"]["Vault"] = "Optional"
c["Misc"]["Security"]["BlacklistAppleUpdate"] = True
c["Misc"]["Boot"]["LauncherOption"] = "Disabled"

# --- UEFI > APFS ------------------------------------------------------------
c["UEFI"]["APFS"]["MinDate"] = -1
c["UEFI"]["APFS"]["MinVersion"] = -1

with open(CFG, "wb") as f:
    plistlib.dump(c, f, fmt=plistlib.FMT_XML)

print("round-14 config written")
print("Kernel Add:", len(k["Add"]), "entries;",
      sum(1 for e in k["Add"] if e.get("Enabled")), "enabled")
print("boot-args:", nv["Add"]["7C436110-AB2A-4BBB-A880-FE41995C9F82"]["boot-args"])
print("ACPI Add:", [e.get("Path") for e in acpi["Add"]])
print("ACPI Patch:", [e.get("Comment") for e in acpi["Patch"]])
print("Emulate Cpuid1Data:", bytes(k["Emulate"]["Cpuid1Data"][:4]).hex())
