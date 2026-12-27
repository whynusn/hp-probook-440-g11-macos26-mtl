#!/bin/sh
# rollback-intelxefb-018.sh: restore the 0.1.7 440 IntelXeFB.kext from the backup and rebuild the AuxKC.
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
BK="/Library/Application Support/intel-gpu-macos-driver/backup-0.1.7-440/Extensions/IntelXeFB.kext"
KC=/Library/KernelCollections/AuxiliaryKernelExtensions.kc
K=/System/Library/Kernels/kernel
[ -d "$BK" ] || { echo "missing backup $BK"; exit 1; }

echo "== 1) restore IntelXeFB 0.1.7"
rm -rf /Library/Extensions/IntelXeFB.kext.new
ditto "$BK" /Library/Extensions/IntelXeFB.kext.new
chown -R root:wheel /Library/Extensions/IntelXeFB.kext.new
chmod -R 755 /Library/Extensions/IntelXeFB.kext.new
rm -rf /Library/Extensions/IntelXeFB.kext
mv /Library/Extensions/IntelXeFB.kext.new /Library/Extensions/IntelXeFB.kext
echo "   ok  /Library/Extensions/IntelXeFB.kext ($(plutil -extract CFBundleVersion raw /Library/Extensions/IntelXeFB.kext/Contents/Info.plist))"

echo "== 2) Auxiliary Kernel Collection"
if kmutil create -n aux --volume-root / --allow-missing-kdk --kernel "$K" \
     -B /System/Library/KernelCollections/BootKernelExtensions.kc \
     -S /System/Library/KernelCollections/SystemKernelExtensions.kc \
     --repository /Library/Extensions -A "$KC.new" -z >/tmp/auxkc-xefb018.log 2>&1 && [ -s "$KC.new" ]; then
    mv -f "$KC.new" "$KC"; echo "   ok  $KC rebuilt"
else
    rm -f "$KC.new"; echo "   FAIL kmutil create: see /tmp/auxkc-xefb018.log"; exit 1
fi
echo "== done. Reboot to load IntelXeFB 0.1.7."
