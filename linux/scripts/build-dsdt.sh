#!/usr/bin/env bash
# Rebuild the patched HP ProBook 460 G11 (8C84) DSDT for macOS.
#
# Steps:
#   1. Run the ThinkBook make-acpi-tables.ps1 (C1/C2/C3/C5/C6/C7/C8/C9) on the
#      OEM DSDT dump -> work/acpi-build/work/DSDT-patched.dsl
#   2. fix-dsdt-dsl.py: unwrap the C2 If (One) wrappers (targets are now
#      unconditional after C3), fix the EC00 Switch disassembly bug, replace
#      ^^PC00.LPCB.EC0.xxx with absolute paths, add forward-reference Externals
#   3. iasl -f compile -> DSDT-fixed.aml
set -euo pipefail

ROOT="$HOME/src/hp-xegfx"
IASL="$HOME/src/tools/acpica-20260408/generate/unix/bin/iasl"
PWSH="$HOME/src/tools/pwsh/pwsh"
SCRIPT="$HOME/src/reference/legion-5-15iax10/make-acpi-tables.ps1"
BUILD="$ROOT/work/acpi-build"

mkdir -p "$BUILD"
"$PWSH" -NoProfile -File "$SCRIPT" \
  -InputDir "$ROOT/reports/SysReport/ACPI" \
  -OpenCoreLog /run/media/wangyu/KINGSTON/opencore-2026-12-25-165300.txt \
  -Iasl "$IASL" \
  -OutDir "$BUILD" \
  -NoDownload

cd "$BUILD/work"
python3 "$ROOT/scripts/fix-dsdt-dsl.py" DSDT-patched.dsl DSDT-fixed.dsl
python3 "$ROOT/scripts/patch-dsdt-hide-ec.py" DSDT-fixed.dsl
"$IASL" -f -p DSDT-fixed DSDT-fixed.dsl

cp DSDT-fixed.aml "$ROOT/efi-min/EFI/OC/ACPI/DSDT.aml"
cp DSDT-fixed.aml "$ROOT/efi/EFI/OC/ACPI/DSDT.aml"
echo "built DSDT-fixed.aml: $(stat -c %s DSDT-fixed.aml) bytes"
