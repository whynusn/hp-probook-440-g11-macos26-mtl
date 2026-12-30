# 升级到 0.1.8（Meteor Lake 版）

> 历程见 [journey.md](journey.md)；坑见 [pitfalls.md](pitfalls.md)。

目标：在保留 440 的 MTL 内核栈（`IntelXe.kext` 0.1.7 MTL 分支、`IntelXeFB.kext` 0.1.7、`HybridPM.kext`）的前提下，把上游 0.1.8 的用户态组件装到系统，拿到 0.1.8 Metal 驱动的 UI 性能修复。

## 前置

- 上游 0.1.8 发布包（`intel-gpu-macos-driver-0.1.8-tahoe`，从 <https://github.com/yusufklncc/intel-gpu-macos-driver/releases/tag/v0.1.8> 下载解压）。
- 440 仓库（<https://github.com/Zmr27732-png/HP-ProBook-440-G11-Hackintosh>）里的 `GPU_and_Sleep/Safari_SSV/`（回滚时恢复 0.1.7 SSV 用）。
- 本仓库的 `scripts/`、`patches/`、`dist/`。

## 准备安装目录

`scripts/install-018.sh` 期望的目录结构（`$H` 为脚本所在目录）：

```
$H/
  Extensions/NMXAccel.kext        0.1.8 官方 + 800 ms 补丁 + MTL/LNL personality（本仓库 dist/NMXAccel.kext）
  Extensions/NMXAGDC.kext         0.1.8 包里的 Library/Extensions/NMXAGDC.kext
  GPUBundles/NVMTLDriverLib.bundle  0.1.8 包里的 Library/GPUBundles/NVMTLDriverLib.bundle
  GPUBundles/nvmtl/*.dylib        0.1.8 包里的 Library/GPUBundles/nvmtl/（libavcodec.63、libavutil.61、libintelxeav1dec、libintelxevenc、libvulkan_intel）
  system-volume/                  0.1.8 包里的 system-volume/（ssv-install.sh + system-layout）
  safari-ssv-440/                 440 仓库的 GPU_and_Sleep/Safari_SSV/
  install-018.sh / rollback-018.sh / fix-nmxaccel-mtl.sh
```

`dist/NMXAccel.kext` 已经是打好补丁的版本（0.1.8 二进制 + 800 ms + MTL/LNL Info.plist + ad-hoc 签名）。如果想从官方 0.1.8 自己打：

```sh
cp -R <0.1.8>/Library/Extensions/NMXAccel.kext Extensions/NMXAccel.kext
python3 patches/NMXAccel/patch-800ms.py Extensions/NMXAccel.kext/Contents/MacOS/NMXAccel
cp patches/NMXAccel/Info.plist Extensions/NMXAccel.kext/Contents/Info.plist
codesign -f -s - Extensions/NMXAccel.kext
```

## 安装

```sh
sudo sh install-018.sh
```

脚本做五件事：

1. 把 0.1.7 的 `/Library/Extensions/{IntelXeFB,NMXAccel,NMXAGDC}.kext` 和 `/Library/GPUBundles/{NVMTLDriverLib.bundle,nvmtl,nvmtl-allow.txt}` 备份到 `/Library/Application Support/intel-gpu-macos-driver/backup-0.1.7-440/`。
2. 安装 0.1.8 的 `NMXAccel.kext`、`NMXAGDC.kext` 到 `/Library/Extensions`（ad-hoc 重签；`IntelXeFB.kext` 保持 0.1.7）。
3. 安装 0.1.8 的 `NVMTLDriverLib.bundle` 和 `nvmtl/*.dylib` 到 `/Library/GPUBundles`（保留 `nvrm610.conf`、`libmtl_preload.dylib`、`intelxedec-webkit`、`ssv-component.plist`、`libintelxeav1dec.dylib.disabled`、`spvcache`、`aircache`）。
4. 用 `kmutil create -n aux` 重建 `/Library/KernelCollections/AuxiliaryKernelExtensions.kc`。
5. 用 0.1.8 的 `system-volume/ssv-install.sh --apply` 安装系统卷副本并 bless 新快照（Safari/WebKit GPU 进程用）。

重启后生效。

## 重启后验证

```sh
kmutil showloaded | grep -E 'IntelXe|NMX|HybridPM'
# 期望：HybridPM 0.1.7、IntelXe 0.1.7、IntelXeFB 0.1.7、NMXAGDC 0.1.5、NMXAccel 0.1.8

ioreg -r -c NMXAccel -d 1 -w0 | grep -E 'MetalPlugin|NMXMetalPluginFrom'
# 期望：MetalPluginName=NVMTLDriver，NMXMetalPluginFrom="system volume"

sysctl debug.nmxaccel_vbl_miss debug.nmxaccel_vbl_due debug.nmxaccel_flips debug.nmxaccel_mark_timeouts
sysctl debug.intelxe.sensors debug.intelxe.disp_boost_stats
shasum -a 256 /System/Library/Extensions/NVMTLDriver.bundle/Contents/MacOS/NVMTLDriver
# 期望：0.1.8 的 cdb5de6c…（重启前是 0.1.7 的 92c9933b…）
```

## 如果 NMXAccel 没加载（重启后卡顿、无液态玻璃、无壁纸）

0.1.8 官方 `NMXAccel.kext` 的 Info.plist 只有 BMG 的 PCI ID，不匹配 8086:7D55。跑：

```sh
sudo sh fix-nmxaccel-mtl.sh
```

它把 `patches/NMXAccel/Info.plist`（含 `NMXAccel-IntelXe-MTL` / `-LNL`）写回 `/Library/Extensions/NMXAccel.kext`，重签并重建 AuxKC，再重启即可。

## 回滚

```sh
sudo sh rollback-018.sh
```

恢复 `/Library/Extensions` 和 `/Library/GPUBundles` 的 0.1.7 备份，重建 AuxKC，并用 440 的 `safari-ssv-440/install-safari-ssv.sh` 恢复 0.1.7 的系统卷副本。重启后回到 0.1.7 栈。

## 为什么 IntelXe.kext 不升级

上游 0.1.8 的 `IntelXe.kext` 只支持 BMG-G21（`xe_platform.cpp` 里 `mtl()` 没有 tester boot-arg、`supported=false`），换上去 MTL 起不来。440 的 0.1.7 MTL 分支源码未公开，无法把 0.1.8 的内核改动（`MEMORY_CAT_ERROR` 修复、display boost 分步提频）合进去。`dist/IntelXe-0.1.8.kext` 是用 440 的 `build.py` 编的 0.1.8（含 LNL/MTL tester personality，但没有 440 的 MTL 补丁），仅作参考，不要装到 MTL 机器上。

## 可选：IntelXeFB 0.1.8 + 440 补丁

`dist/IntelXeFB-0.1.8.kext` 是 0.1.8 `IntelXeFB.cpp` 与 440 补丁的合并版（`patches/IntelXeFB-0.1.8/`），0.1.8 的 VRR window / 热插拔 EDID 对这台 eDP 笔记本用不上，未在实机验证，默认不装。要试的话：备份 `/Library/Extensions/IntelXeFB.kext`，替换后重建 AuxKC 并重启，确认光标/亮度/PSR 正常。
