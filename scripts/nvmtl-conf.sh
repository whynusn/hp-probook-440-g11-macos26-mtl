#!/bin/sh
# nvmtl-conf.sh — write the tested /Library/GPUBundles/nvmtl/nvrm610.conf for this Meteor Lake machine.
# Run as root: sudo sh nvmtl-conf.sh
# A/B results (2026-12-28, 0.1.8 plugin, IntelXe.kext 0.1.7, IntelXeFB 0.1.8):
#   INTELXEDEC_DIRECT=all  4K HEVC 60 frames: libavcodec 64.3 fps / 5.72 ms CPU per frame
#                          -> direct 82.4 fps / 2.05 ms, 0 errors (upstream default since 0.1.5)
#   NVMTL_ICB_DGC=1        mtl_gpu_icb2 12 PASS / 0 FAIL (baseline without the knob refuses, exit 2)
#   NVMTL_SPARSE_TEXTURES=1 + NVMTL_SPARSE_TIER2=1
#                          mtl_sparse 106/106, mtl_sparse_buffer 27/27, mtl_sparse_tier2 21/21
#   NVMTL_METAL4=1         mtl4_e2e 50 PASS / 2 FAIL (cross-queue event wait, counter heap resolve) -> left off
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
D=/Library/GPUBundles/nvmtl
CONF="$D/nvrm610.conf"
if [ -f "$CONF" ]; then
    cp -p "$CONF" "$CONF.bak.$(date +%Y%m%d-%H%M%S)"
fi
cat > "$CONF" <<'EOF'
# Meteor Lake (8086:7D55, Media GT 13.00) with HuC 8.5.4 + GSC cv102.1.0 PXP 4.3 auth:
NVMTL_NO_INTELXEDEC_AVC=0
# Direct Vulkan Video decode (0.1.5+, upstream default on). A/B on this MTL: 4K HEVC 64.3 -> 82.4 fps,
# 5.72 -> 2.05 ms CPU per frame, 0 errors.
INTELXEDEC_DIRECT=all
# Tested on this MTL with the 0.1.8 plugin (2026-12-28), upstream tests all pass:
#   mtl_gpu_icb2 12/12, mtl_sparse 106/106, mtl_sparse_buffer 27/27, mtl_sparse_tier2 21/21.
# Remove these three lines if an app misbehaves.
NVMTL_ICB_DGC=1
NVMTL_SPARSE_TEXTURES=1
NVMTL_SPARSE_TIER2=1
# Not enabled: NVMTL_METAL4=1 (mtl4_e2e 50 PASS / 2 FAIL on this MTL: cross-queue event wait, counter heap resolve).
EOF
chown root:wheel "$CONF"
chmod 644 "$CONF"
echo "wrote $CONF"
