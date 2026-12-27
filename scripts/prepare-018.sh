#!/bin/sh
# prepare-018.sh: assemble the directory that install-018.sh expects, from
#   - the upstream 0.1.8 package (intel-gpu-macos-driver-0.1.8-tahoe, unpacked)
#   - the 440 repo (HP-ProBook-440-G11-Hackintosh, cloned)
#   - this repo (dist/NMXAccel.kext, patches/, scripts/)
#
# Usage: sh prepare-018.sh <0.1.8 package dir> <440 repo dir> <output dir>
# Then:  sudo sh <output dir>/install-018.sh
set -eu
[ $# -eq 3 ] || { echo "usage: sh $0 <0.1.8 package dir> <440 repo dir> <output dir>"; exit 1; }
PKG=$(cd "$1" && pwd)
R440=$(cd "$2" && pwd)
OUT=$3
HERE=$(cd "$(dirname "$0")" && pwd)
REPO=$(cd "$HERE/.." && pwd)

[ -d "$PKG/Library/Extensions/NMXAccel.kext" ] || { echo "not a 0.1.8 package: $PKG"; exit 1; }
[ -d "$R440/GPU_and_Sleep/Safari_SSV" ] || { echo "not the 440 repo: $R440"; exit 1; }

mkdir -p "$OUT/Extensions" "$OUT/GPUBundles/nvmtl"
rm -rf "$OUT/Extensions/NMXAccel.kext" "$OUT/Extensions/NMXAGDC.kext" \
       "$OUT/GPUBundles/NVMTLDriverLib.bundle" "$OUT/system-volume" "$OUT/safari-ssv-440"

# NMXAccel 0.1.8 + 800 ms + MTL/LNL personality (built from the official 0.1.8 binary by patches/NMXAccel)
cp -R "$REPO/dist/NMXAccel.kext" "$OUT/Extensions/NMXAccel.kext"
cp -R "$PKG/Library/Extensions/NMXAGDC.kext" "$OUT/Extensions/NMXAGDC.kext"
cp -R "$PKG/Library/GPUBundles/NVMTLDriverLib.bundle" "$OUT/GPUBundles/NVMTLDriverLib.bundle"
for f in libavcodec.63.dylib libavutil.61.dylib libintelxeav1dec.dylib libintelxevenc.dylib libvulkan_intel.dylib; do
    cp "$PKG/Library/GPUBundles/nvmtl/$f" "$OUT/GPUBundles/nvmtl/$f"
done
cp -R "$PKG/system-volume" "$OUT/system-volume"
cp -R "$R440/GPU_and_Sleep/Safari_SSV" "$OUT/safari-ssv-440"
cp "$HERE/install-018.sh" "$HERE/rollback-018.sh" "$HERE/fix-nmxaccel-mtl.sh" "$OUT/"
chmod +x "$OUT"/*.sh

echo "prepared $OUT"
echo "next: sudo sh \"$OUT/install-018.sh\""
