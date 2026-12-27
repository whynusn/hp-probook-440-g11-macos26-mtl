#!/bin/sh
# install-intelxefb-018.sh: install the merged IntelXeFB 0.1.8 (0.1.8 source + 440 patches) on the HP ProBook 440 G11.
#
# Replaces /Library/Extensions/IntelXeFB.kext (0.1.7 440) with dist/IntelXeFB-0.1.8.kext and rebuilds the
# Auxiliary Kernel Collection. The 0.1.7 kext is backed up first (backup-0.1.7-440/Extensions/IntelXeFB.kext).
# Reboot to load. Rollback: sudo sh rollback-intelxefb-018.sh
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
H=$(cd "$(dirname "$0")" && pwd)
SRC="${1:-$H/../dist/IntelXeFB-0.1.8.kext}"
[ -d "$SRC" ] || { echo "missing $SRC (pass the path to IntelXeFB-0.1.8.kext)"; exit 1; }
BK="/Library/Application Support/intel-gpu-macos-driver/backup-0.1.7-440"
KC=/Library/KernelCollections/AuxiliaryKernelExtensions.kc
K=/System/Library/Kernels/kernel

echo "== 1) backup of the 0.1.7 IntelXeFB -> $BK/Extensions/IntelXeFB.kext"
mkdir -p "$BK/Extensions"
if [ ! -e "$BK/Extensions/IntelXeFB.kext" ]; then
    ditto /Library/Extensions/IntelXeFB.kext "$BK/Extensions/IntelXeFB.kext"
    echo "   backed up"
else
    echo "   backup already exists ($(plutil -extract CFBundleVersion raw "$BK/Extensions/IntelXeFB.kext/Contents/Info.plist"))"
fi

echo "== 2) install IntelXeFB 0.1.8"
rm -rf /Library/Extensions/IntelXeFB.kext.new
ditto "$SRC" /Library/Extensions/IntelXeFB.kext.new
xattr -dr com.apple.quarantine /Library/Extensions/IntelXeFB.kext.new 2>/dev/null || true
chown -R root:wheel /Library/Extensions/IntelXeFB.kext.new
chmod -R 755 /Library/Extensions/IntelXeFB.kext.new
codesign -f -s - /Library/Extensions/IntelXeFB.kext.new >/dev/null
rm -rf /Library/Extensions/IntelXeFB.kext
mv /Library/Extensions/IntelXeFB.kext.new /Library/Extensions/IntelXeFB.kext
echo "   ok  /Library/Extensions/IntelXeFB.kext ($(plutil -extract CFBundleVersion raw /Library/Extensions/IntelXeFB.kext/Contents/Info.plist))"

echo "== 3) Auxiliary Kernel Collection"
if kmutil create -n aux --volume-root / --allow-missing-kdk --kernel "$K" \
     -B /System/Library/KernelCollections/BootKernelExtensions.kc \
     -S /System/Library/KernelCollections/SystemKernelExtensions.kc \
     --repository /Library/Extensions -A "$KC.new" -z >/tmp/auxkc-xefb018.log 2>&1 && [ -s "$KC.new" ]; then
    mv -f "$KC.new" "$KC"; echo "   ok  $KC rebuilt"
else
    rm -f "$KC.new"; echo "   FAIL kmutil create: see /tmp/auxkc-xefb018.log (previous collection unchanged)"; exit 1
fi

echo ""
echo "== done. Reboot to load IntelXeFB 0.1.8."
echo "   rollback: sudo sh \"$H/rollback-intelxefb-018.sh\""
