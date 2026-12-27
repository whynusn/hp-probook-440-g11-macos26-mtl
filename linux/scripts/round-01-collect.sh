#!/bin/bash
# Round 1 collection script. Run on macOS (Recovery Terminal or installed system), no sudo needed.
# Writes round-01-<timestamp>/ to the USB exchange folder.
set -uo pipefail
OUT="/Volumes/KINGSTON/XEGFX-EXCHANGE/round-01-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$OUT"
{
  echo "== date"; date
  echo "== sw_vers"; sw_vers 2>&1
  echo "== uname"; uname -a 2>&1
  echo "== cpu"; sysctl -n machdep.cpu.brand_string 2>&1; sysctl -n hw.ncpu hw.memsize 2>&1
  echo "== bootargs"; sysctl -n kern.bootargs 2>&1; nvram -p 2>/dev/null | grep -E 'boot-args|csr-active-config'
  echo "== csrutil"; csrutil status 2>&1
  echo "== diskutil"; diskutil list 2>&1
  echo "== pmset"; pmset -g 2>&1
  echo "== kexts"; kmutil showloaded --list-only 2>&1 | head -120
  echo "== nvram"; nvram -p 2>&1 | head -100
} > "$OUT/system.txt" 2>&1
system_profiler SPHardwareDataType SPSoftwareDataType SPDisplaysDataType SPNetworkDataType SPAudioDataType SPBluetoothDataType SPPowerDataType > "$OUT/system_profiler.txt" 2>&1
ioreg -l -w0 > "$OUT/ioreg.txt" 2>&1
ioreg -l -w0 -r -c XeGfxResident > "$OUT/ioreg-XeGfxResident.txt" 2>&1
ioreg -l -w0 -r -c IOPCIDevice > "$OUT/ioreg-IOPCIDevice.txt" 2>&1
ioreg -l -w0 -r -c AppleBacklightDisplay > "$OUT/ioreg-backlight.txt" 2>&1
ioreg -l -w0 -r -c IOFramebuffer > "$OUT/ioreg-framebuffer.txt" 2>&1
log show --last 10m --style compact > "$OUT/log-last10m.txt" 2>&1
{ ls -la /Library/Extensions /Library/GPUBundles /Library/XeGfx 2>&1; } > "$OUT/library.txt" 2>&1
sync
echo "wrote $OUT"
ls -la "$OUT"
