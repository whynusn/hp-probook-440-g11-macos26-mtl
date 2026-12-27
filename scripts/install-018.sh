#!/bin/sh
# install-018.sh: intel-gpu-macos-driver 0.1.8 (official binaries) for the HP ProBook 440 G11 (Meteor Lake 8086:7D55).
#
# Installs:
#   /Library/Extensions/NMXAccel.kext    0.1.8 + 800 ms surface wait (kSurfGpuWaitMs 100 -> 800, the 440 patch)
#   /Library/Extensions/NMXAGDC.kext     0.1.8 package
#   /Library/GPUBundles/NVMTLDriverLib.bundle  0.1.8 Metal driver (less CPU per frame for CoreAnimation tiles,
#                                              System Settings faster, WindowServer cheaper, camera 4:2:2, ...)
#   /Library/GPUBundles/nvmtl/*.dylib    0.1.8 Mesa/Vulkan + codecs (keeps nvrm610.conf, libmtl_preload.dylib, markers)
#   /System/Library/Extensions/NVMTLDriver.bundle  0.1.8 system-volume copy (Safari/WebKit), new boot snapshot
#   Auxiliary Kernel Collection rebuilt
#
# Kept as they are (the 440 build, the only ones with Meteor Lake support):
#   /Library/Extensions/IntelXeFB.kext  0.1.7 + 440 patches (DMC v2.23, DC6/PSR1, VRAM pool, sysmem scanout/cursor)
#   EFI: IntelXe.kext 0.1.7 (MTL fork), HybridPM.kext (MCHBAR guard), config.plist
#   tune.sh, HybridPM
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
H=$(cd "$(dirname "$0")" && pwd)
BK="/Library/Application Support/intel-gpu-macos-driver/backup-0.1.7-440"
KC=/Library/KernelCollections/AuxiliaryKernelExtensions.kc
K=/System/Library/Kernels/kernel
GB=/Library/GPUBundles

put() { # put SRC DST: replace DST with a root-owned copy of SRC
    rm -rf "$2.new"; ditto "$1" "$2.new"; xattr -dr com.apple.quarantine "$2.new" 2>/dev/null || true
    chown -R root:wheel "$2.new"; chmod -R go-w "$2.new"
    rm -rf "$2"; mv "$2.new" "$2"
}

echo "== 1) backup of the 0.1.7 stack -> $BK"
mkdir -p "$BK/Extensions" "$BK/GPUBundles"
for k in IntelXeFB NMXAccel NMXAGDC; do
    [ -e "/Library/Extensions/$k.kext" ] && [ ! -e "$BK/Extensions/$k.kext" ] && ditto "/Library/Extensions/$k.kext" "$BK/Extensions/$k.kext"
done
for g in NVMTLDriverLib.bundle nvmtl nvmtl-allow.txt; do
    [ -e "$GB/$g" ] && [ ! -e "$BK/GPUBundles/$g" ] && ditto "$GB/$g" "$BK/GPUBundles/$g"
done
echo "   ok  $BK"

echo "== 2) /Library/Extensions (NMXAccel, NMXAGDC; IntelXeFB 0.1.7 stays)"
for k in NMXAccel NMXAGDC; do
    put "$H/Extensions/$k.kext" "/Library/Extensions/$k.kext"
    chmod -R 755 "/Library/Extensions/$k.kext"
    codesign -f -s - "/Library/Extensions/$k.kext" >/dev/null
    echo "   ok  /Library/Extensions/$k.kext ($(plutil -extract CFBundleVersion raw "/Library/Extensions/$k.kext/Contents/Info.plist"))"
done
echo "   kept /Library/Extensions/IntelXeFB.kext ($(plutil -extract CFBundleVersion raw /Library/Extensions/IntelXeFB.kext/Contents/Info.plist), 440 build)"

echo "== 3) /Library/GPUBundles"
put "$H/GPUBundles/NVMTLDriverLib.bundle" "$GB/NVMTLDriverLib.bundle"
codesign -f -s - "$GB/NVMTLDriverLib.bundle" >/dev/null 2>&1 || true
for f in "$H/GPUBundles/nvmtl"/*.dylib; do
    install -o root -g wheel -m 755 "$f" "$GB/nvmtl/$(basename "$f")"
    echo "   ok  $GB/nvmtl/$(basename "$f")"
done
chown -R root:wheel "$GB/NVMTLDriverLib.bundle" "$GB/nvmtl"
chmod 1777 "$GB/nvmtl/spvcache" "$GB/nvmtl/aircache" 2>/dev/null || true
echo "   kept: $(ls "$GB/nvmtl" | grep -E 'nvrm610.conf|libmtl_preload|intelxedec-webkit|ssv-component|libintelxeav1dec.dylib.disabled' | tr '\n' ' ')"

echo "== 4) Auxiliary Kernel Collection"
if kmutil create -n aux --volume-root / --allow-missing-kdk --kernel "$K" \
     -B /System/Library/KernelCollections/BootKernelExtensions.kc \
     -S /System/Library/KernelCollections/SystemKernelExtensions.kc \
     --repository /Library/Extensions -A "$KC.new" -z >/tmp/auxkc-018.log 2>&1 && [ -s "$KC.new" ]; then
    mv -f "$KC.new" "$KC"; echo "   ok  $KC rebuilt"
else
    rm -f "$KC.new"; echo "   FAIL kmutil create: see /tmp/auxkc-018.log (previous collection unchanged)"; exit 1
fi

echo "== 5) system-volume copy 0.1.8 (Safari / WebKit GPU process)"
bash "$H/system-volume/ssv-install.sh" --apply

echo ""
echo "== done. Reboot to load 0.1.8."
echo "   rollback (safe mode if needed): sudo sh \"$H/rollback-018.sh\""
