#!/bin/sh
# fix-nmxaccel-mtl.sh: the official 0.1.8 NMXAccel.kext only matches BMG PCI IDs
# (0xe20b/0xe20c/0xe211/0xe212). The 440 build carried extra personalities for
# Lunar Lake and Meteor Lake (0x7d55). Without the MTL personality NMXAccel never
# matches the 8086:7D55 GPU, so Metal acceleration is gone (software rendering:
# no Liquid Glass, no wallpaper, everything slow).
#
# This restores the LNL + MTL personalities on the 0.1.8 NMXAccel, re-signs it
# ad-hoc and rebuilds the Auxiliary Kernel Collection. Reboot afterwards.
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
H=$(cd "$(dirname "$0")" && pwd)
KC=/Library/KernelCollections/AuxiliaryKernelExtensions.kc
K=/System/Library/Kernels/kernel
KEXT=/Library/Extensions/NMXAccel.kext

echo "== 1) NMXAccel Info.plist: add LNL + MTL personalities"
cp "$H/Extensions/NMXAccel.kext/Contents/Info.plist" "$KEXT/Contents/Info.plist"
chown root:wheel "$KEXT/Contents/Info.plist"
chmod 644 "$KEXT/Contents/Info.plist"
plutil -lint "$KEXT/Contents/Info.plist"
plutil -p "$KEXT/Contents/Info.plist" | grep -E 'NMXAccel-IntelXe|IOPCIPrimaryMatch'

echo "== 2) re-sign NMXAccel.kext (ad-hoc)"
codesign -f -s - "$KEXT" >/dev/null
codesign -dv "$KEXT" 2>&1 | grep -E 'Identifier|Signature'

echo "== 3) Auxiliary Kernel Collection"
if kmutil create -n aux --volume-root / --allow-missing-kdk --kernel "$K" \
     -B /System/Library/KernelCollections/BootKernelExtensions.kc \
     -S /System/Library/KernelCollections/SystemKernelExtensions.kc \
     --repository /Library/Extensions -A "$KC.new" -z >/tmp/auxkc-fix.log 2>&1 && [ -s "$KC.new" ]; then
    mv -f "$KC.new" "$KC"; echo "   ok  $KC rebuilt"
else
    rm -f "$KC.new"; echo "   FAIL kmutil create: see /tmp/auxkc-fix.log (previous collection unchanged)"; exit 1
fi

echo ""
echo "== done. Reboot: NMXAccel 0.1.8 will match 8086:7D55 again."
