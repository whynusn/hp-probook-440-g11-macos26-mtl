# 诊断记录（2026-12-27）

> 完整时间线见 [journey.md](journey.md)；坑速查见 [pitfalls.md](pitfalls.md)。

本机：HP ProBook 440 G11，Core Ultra 5 125H（Meteor Lake 0xAA），Arc Graphics 8086:7D55，32 GB，2560×1600 @ 120 Hz eDP HiDPI，macOS 26.7 (25G229)。

## 1. GPU 被 440 的防 PL4 调优封顶在 1450 MHz

- 440 的 `tune.sh` 每 120 s 写 `debug.intelxe.slpc_max 1450`，NVRAM 里还有 `intelxe-gpu-max-mhz=1450`。
- `debug.intelxe.sensors` 显示 RP0 2200 MHz，但 act 长期 1450 MHz。
- 处理：`tune.sh` 改为 `slpc_max 2200`、`disp_boost_mhz 0`、`disp_boost_misses 1`、`disp_boost_idle_ms 1000`、`surfvram_mb 2048`、`pl1_mw 32000`、`pl2_mw 64000`、60 s 后 `psr 2`；删除 NVRAM `intelxe-gpu-max-mhz`。
- 结果：act 1950–2200 MHz，`throttle 0x0d000100`（PL4 间歇限频，见下）。

## 2. HP EC 的 PL1 17 W / PL2 35 W 写在 MCHBAR 0x59A0

- MSR 0x610 是 32/64 W，但实际生效的是 MSR 0x610 与 MCHBAR 0x59A0（00:00.0）的较低者；HP EC 在开机/S0ix 唤醒后把 17/35 W 写进 0x59A0。
- 只写 MSR 0x610 无效。`HybridPM.kext` 增加 `enforceMchFloor()` 守护 MCHBAR（见 `patches/HybridPM/`），下限由 `debug.hybridpm.pl1_mw` / `pl2_mw` 控制（32000 / 64000）。
- 结果：16 线程 package 39.7 W、P 核 4229 MHz、92 °C、`debug.hybridpm.limits` 显示 `OTHER MAX_TURBO`。
- 原有 PL4 守护（MSR 0x601 ≥ 109 W，防 HP EC 35 W 唤醒锁）保留。

## 3. 0.1.8 官方组件与 MTL

- 上游 0.1.8 `IntelXe.kext` 不支持 MTL：`xe_platform.cpp` 里只有 BMG-G21 `supported=true`；`mtl()` 没有 tester boot-arg，`missing = "Xe_LPG integrated (12.70): integrated memory path (no VRAM/BAR2), xelpg PAT (5) / MTL MOCS (uc 9), ..."`。
- 440 的 `IntelXe.kext` 0.1.7 是作者改过的 MTL 分支（strings 含 `Xe_LPG integrated (12.70): experimental integrated memory, xelpg PAT (5) / MTL MOCS (uc 9), MTL LRC images, and HuC + GSC PXP 4.3 media decode; boot with -intelxe_allow_mtl`），源码未公开（440 仓库 `SourcePatches/` 只有 HybridPM、IntelXeFB、RTLWireDriver）。
- 其他 fork：`yuanshuai2017/intel-gpu-macos-driver` 的 lnl-130v 等分支只有 LNL；`blackrion/intelxe-mtl`（mtl-bringup 分支）是 0.1.8 的 MTL fork，但 `missing = "Experimental graphics and media GTs (-intelxe_allow_mtl for 7d55 only), GSC pending"`，无 GSC/HuC PXP；H3C 仓库只有编译好的 0.1.7 kext。
- 结论：EFI 的 `IntelXe.kext` 保持 0.1.7 MTL 分支；升级 0.1.8 的 NMXAccel、NMXAGDC、NVMTLDriverLib、nvmtl 库、系统卷副本。

### 3.1 0.1.8 NMXAccel 的 MTL 匹配问题（重启后卡顿/无玻璃/无壁纸的根因）

- 0.1.8 官方 `NMXAccel.kext/Contents/Info.plist` 只有一个 personality `NMXAccel-IntelXe`，`IOPCIPrimaryMatch = "0xe20b8086 0xe20c8086 0xe2118086 0xe2128086"`（BMG）。
- 440 的 0.1.7 版有三个：`NMXAccel-IntelXe`（BMG）、`NMXAccel-IntelXe-LNL`（`0x64208086 0x64a08086 0x64b08086`）、`NMXAccel-IntelXe-MTL`（`0x7d408086 0x7d458086 0x7d558086 0x7d608086 0x7dd58086`）。
- 0.1.8 装完重启后 `kmutil showloaded` 没有 NMXAccel，`debug.nmxaccel_*` 全部消失，`ioreg` 里只有通用 `IOAccelerator`（`MetalPluginName=AGXMetalA12`），WindowServer 316% CPU 软件渲染 → 卡顿、液态玻璃和壁纸消失。
- 修复：把 LNL + MTL personality 加回 0.1.8 的 Info.plist（`patches/NMXAccel/Info.plist`），`codesign -f -s -`，重建 AuxKC，重启。之后 NMXAccel 0.1.8 正常加载，`MetalPluginName=NVMTLDriver`、`NMXMetalPluginFrom="system volume"`。

### 3.2 0.1.8 NMXAccel 的 800 ms surface wait

- 440 的 0.1.7 NMXAccel 把 `kSurfGpuWaitMs` 从 100 ms 调到 800 ms（冷启动首次液态玻璃锁屏时 GPU 管线编译超过 100 ms 会黑闪/未绘完）。
- 0.1.8 官方二进制在 0x13e8c 是 `mov edi, 0x64`（100），用 `patches/NMXAccel/patch-800ms.py` 改成 `mov edi, 0x320`（800），重签。

### 3.3 0.1.8 带来的 UI 收益

- Metal 驱动（NVMTLDriverLib 0.1.8，nullmoth 3.0/3.1 + shader-cache 路径修复）：CoreAnimation 网格/字形/模糊 tile 的 framebuffer-fetch overlap 检查快 5–15 倍；系统设置打开更快、WindowServer 更省 CPU；Memoji/锁屏/Spotlight 不再崩。
- 0.1.8 的 `IntelXe.kext` 两项修复（`MEMORY_CAT_ERROR`、display boost 分步提频）因 MTL 不支持拿不到；display boost 用 `disp_boost_misses=1` + `disp_boost_mhz=0` 在 0.1.7 上部分等效。

## 4. 着色器缓存与 UI 延迟（为什么首启慢、热缓存后仍不如 Windows/Linux）

- Metal 管线状态对象（PSO）首次使用时才编译；这套驱动在 CPU 上做 AIR → SPIR-V（nullmoth 翻译器，单着色器 55–534 ms）+ SPIR-V → Intel ISA（Mesa，约 200–300 ms），结果缓存在 `aircache` / `spvcache`，第二次 HIT 0.1–0.3 ms。
- 缓存 key 带驱动 hash（0.1.8 为 `sha256-c3aaddbd…`）和 specialization constants：换驱动版本或换参数 = 新变体 = 重新编译。
- 实测：开机后 168 次管线构建，合计 138 s，中位 0.78 s，p90 1.13 s，最大 1.47 s；`~/Library/Caches/nvmtl/aircache` 新增约 7400 个文件；最近一小时 109 miss / 259 hit。
- 系统设置每个面板是独立 ExtensionKit 进程（按需启动、XPC 托管、闲置会被杀）：首次进面板 300–1100 ms（Focus 5080 ms、Keyboard 3306 ms，着色器编译），再次进 36–400 ms（中位约 200 ms：进程启动 30–100 ms + SwiftUI/AppKit/NVMTLDriver 初始化约 300–600 ms + 视图/首帧约 200–400 ms）。
- WindowServer present 路径：`debug.nmxaccel_present_us` mark（GPU 工作）约 4.6–7.7 ms + flip（等 vblank）约 5–6.5 ms = 11–15 ms/帧，上限约 74 fps，错帧 18%。
- 结论：这是翻译层 + Meteor Lake 核显 + macOS 26 Liquid Glass 的固有上限，不是某个开关没开对。

## 5. 其他

- PSR1 Link-Off + DC6 开关测试无提升，保留 `psr=2`。
- `surfvram_mb=2048`（`intelxe_surfvram=2`）。
- 0.1.8 栈下开机以来 1 次 GT reset（"job never started in 5000 ms"）、8 次 800 ms mark timeout，集中在首启编译风暴期间，之后计数不再增长。
- GRUB：内置盘 disk0s1 有 `EFI/Microsoft`（Windows）、`EFI/Boot/bootx64.efi`（= `EFI/cachyos/grubx64.efi`，GRUB fallback）、`EFI/cachyos/grubx64.efi`（内嵌 prefix `(,gpt4)/@/boot/grub`，配置在 btrfs 分区 disk0s4，macOS 写不了）。已把 U 盘 `EFI/OC` 复制到内置盘 `EFI/OC`；GRUB 条目需在 CachyOS 里跑 `scripts/add-macos-grub.sh`。
