#!/bin/bash
# Collect the Linux-side hardware baseline for the HP ProBook 460 G11 XeGfx port.
# Read-only; writes reports/linux-baseline.txt and copies ACPI tables to reports/acpi/.
set -uo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$HERE/reports/linux-baseline.txt"
ACPI="$HERE/reports/acpi"
mkdir -p "$ACPI"
{
  echo "== date"; date -Is
  echo "== os"; cat /etc/os-release | head -6; uname -a
  echo "== dmi"; for f in sys_vendor product_name product_version board_name product_sku bios_version bios_date; do printf '%s: ' "$f"; cat "/sys/class/dmi/id/$f" 2>/dev/null; done
  echo "== cpu"; lscpu | grep -E 'Model name|Architecture|CPU\(s\)|Thread|Core|Socket|Virtualization' | head -8
  echo "== mem"; free -h
  echo "== disk"; lsblk -o NAME,SIZE,TYPE,FSTYPE,LABEL,MOUNTPOINT /dev/nvme0n1 2>/dev/null; df -h / /home 2>/dev/null
  echo "== cmdline"; cat /proc/cmdline
  echo "== secureboot"; od -An -t u1 /sys/firmware/efi/efivars/SecureBoot-* 2>/dev/null | tail -1
  echo "== mem_sleep"; cat /sys/power/mem_sleep 2>/dev/null
  echo "== efibootmgr"; efibootmgr 2>&1 | head -15
  echo "== lspci"; lspci -nnk 2>/dev/null | grep -E '^[0-9a-f]{2}:[0-9a-f]{2}\.[0-9]|Subsystem|Kernel driver in use|Kernel modules' | head -120
  echo "== edid"; edid-decode /sys/class/drm/card1-eDP-1/edid 2>/dev/null | head -80
  echo "== audio codecs"; for f in /proc/asound/card*/codec#*; do echo "-- $f"; grep -E 'Codec:|Vendor Id:|Subsystem Id:|Chip:' "$f" 2>/dev/null | head -6; done
  echo "== power"; ls /sys/class/power_supply/ 2>/dev/null; grep -E 'NAME|MANUFACTURER|MODEL_NAME|ENERGY_FULL|CYCLE_COUNT' /sys/class/power_supply/BAT*/uevent 2>/dev/null | head -8
  echo "== input"; grep -iE 'Name|Phys' /proc/bus/input/devices 2>/dev/null | grep -iE 'touchpad|elan|synaptics|i2c' | head -10
  echo "== usb"; lsusb 2>/dev/null | head -20
  echo "== i915 dmesg"; dmesg 2>/dev/null | grep -iE 'i915|guc|huc|stolen|ggc' | head -30
  echo "== acpi tables"; ls /sys/firmware/acpi/tables/ 2>/dev/null
} > "$OUT" 2>&1
cp /sys/firmware/acpi/tables/DSDT "$ACPI/DSDT.aml" 2>/dev/null
cp /sys/firmware/acpi/tables/SSDT*.aml "$ACPI/" 2>/dev/null
cp /sys/firmware/acpi/tables/FACP "$ACPI/FACP.aml" 2>/dev/null
cp /sys/firmware/acpi/tables/MCFG "$ACPI/MCFG.aml" 2>/dev/null
cp /sys/firmware/acpi/tables/DMAR "$ACPI/DMAR.aml" 2>/dev/null
cp /sys/class/drm/card1-eDP-1/edid "$ACPI/edid-eDP-1.bin" 2>/dev/null
echo "wrote $OUT and $ACPI"
