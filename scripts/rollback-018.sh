#!/bin/sh
# rollback-018.sh: put the 0.1.7 stack (440 build) back and rebuild the Auxiliary Kernel Collection.
# Run from safe mode if the 0.1.8 stack does not boot: sudo sh rollback-018.sh
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
H=$(cd "$(dirname "$0")" && pwd)
BK="/Library/Application Support/intel-gpu-macos-driver/backup-0.1.7-440"
KC=/Library/KernelCollections/AuxiliaryKernelExtensions.kc
K=/System/Library/Kernels/kernel
GB=/Library/GPUBundles
[ -d "$BK/Extensions" ] || { echo "no backup at $BK"; exit 1; }

put() {
    rm -rf "$2.new"; ditto "$1" "$2.new"; xattr -dr com.apple.quarantine "$2.new" 2>/dev/null || true
    chown -R root:wheel "$2.new"; chmod -R go-w "$2.new"
    rm -rf "$2"; mv "$2.new" "$2"
}

echo "== restoring /Library/Extensions from $BK"
for k in IntelXeFB NMXAccel NMXAGDC; do
    [ -d "$BK/Extensions/$k.kext" ] || continue
    put "$BK/Extensions/$k.kext" "/Library/Extensions/$k.kext"
    chmod -R 755 "/Library/Extensions/$k.kext"
    codesign -f -s - "/Library/Extensions/$k.kext" >/dev/null
    echo "   ok  /Library/Extensions/$k.kext ($(plutil -extract CFBundleVersion raw "/Library/Extensions/$k.kext/Contents/Info.plist"))"
done

echo "== restoring /Library/GPUBundles from $BK"
put "$BK/GPUBundles/NVMTLDriverLib.bundle" "$GB/NVMTLDriverLib.bundle"
codesign -f -s - "$GB/NVMTLDriverLib.bundle" >/dev/null 2>&1 || true
for f in "$BK/GPUBundles/nvmtl"/*.dylib; do
    install -o root -g wheel -m 755 "$f" "$GB/nvmtl/$(basename "$f")"
done
chown -R root:wheel "$GB/NVMTLDriverLib.bundle" "$GB/nvmtl"
chmod 1777 "$GB/nvmtl/spvcache" "$GB/nvmtl/aircache" 2>/dev/null || true
echo "   ok"

echo "== Auxiliary Kernel Collection"
if kmutil create -n aux --volume-root / --allow-missing-kdk --kernel "$K" \
     -B /System/Library/KernelCollections/BootKernelExtensions.kc \
     -S /System/Library/KernelCollections/SystemKernelExtensions.kc \
     --repository /Library/Extensions -A "$KC.new" -z >/tmp/auxkc-rollback.log 2>&1 && [ -s "$KC.new" ]; then
    mv -f "$KC.new" "$KC"; echo "   ok  $KC rebuilt"
else
    rm -f "$KC.new"; echo "   FAIL kmutil create: see /tmp/auxkc-rollback.log"; exit 1
fi

echo "== system-volume copy: back to the 0.1.7 one (440 Safari SSV installer)"
if [ -f "$H/safari-ssv-440/install-safari-ssv.sh" ]; then
    bash "$H/safari-ssv-440/install-safari-ssv.sh" --apply || echo "   warn: SSV restore failed; Safari falls back to the /Library copy"
fi
echo "== done. Reboot."
