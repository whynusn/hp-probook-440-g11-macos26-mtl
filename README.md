# HP ProBook 440 G11 · macOS 26 (Tahoe) · Meteor Lake iGPU

HP ProBook 440 G11 上 macOS 26.7 的 Intel Arc 核显（Meteor Lake，8086:7D55）适配与优化记录：在 440 的 0.1.7 黑苹果栈基础上，把上游 `intel-gpu-macos-driver` 0.1.8 的官方组件移植到 Meteor Lake，并修掉 GPU 频率/功耗封顶和 0.1.8 的 MTL 匹配问题。

> English summary: HP ProBook 440 G11 (Core Ultra 5 125H, Meteor Lake, Arc Graphics 8086:7D55) running macOS 26.7. This repo records the Meteor Lake bring-up fixes on top of the 440 0.1.7 stack and the port of the official 0.1.8 user-space components (NMXAccel, NMXAGDC, NVMTLDriverLib, nvmtl, system-volume copy) to MTL, including the NMXAccel Info.plist MTL personality that 0.1.8 dropped, the 800 ms surface-wait patch, the HybridPM MCHBAR PL1/PL2 guard, and the GPU clock cap removal. `IntelXe.kext` stays at the 440 0.1.7 MTL fork because upstream 0.1.8 does not support Meteor Lake.

## 机器

| | |
|---|---|
| 机型 | HP ProBook 440 G11 |
| CPU | Intel Core Ultra 5 125H（Meteor Lake，model 0xAA，6P+8E+2LPE） |
| GPU | Intel Arc Graphics `8086:7D55`（Xe_LPG，graphics 12.70，media 13.00） |
| 内存 | 32 GB |
| 屏幕 | 2560×1600 @ 120 Hz eDP，HiDPI（UI 1280×800） |
| 系统 | macOS 26.7 (25G229) |
| 引导 | OpenCore（U 盘 EFI + 内置盘 EFI/OC 副本） |

## 基线

- 440 的 0.1.7 栈：<https://github.com/Zmr27732-png/HP-ProBook-440-G11-Hackintosh>（`IntelXe.kext` 0.1.7 MTL 分支、定制 `IntelXeFB.kext`、`NMXAccel` 800 ms、`HybridPM` PL4 守护、`tune.sh`、Safari SSV）。
- 上游驱动：<https://github.com/yusufklncc/intel-gpu-macos-driver>（0.1.8，2026-12-07）。

## 这个仓库做了什么

### 1. 解除 GPU 频率封顶（1450 → 2200 MHz）

440 的 `tune.sh` 把 `debug.intelxe.slpc_max` 设成 1450，并写了 NVRAM `intelxe-gpu-max-mhz=1450`（为防 PL4 限频的保守调优）。本机实测 GPU 长期被压在 1450 MHz，而 RP0 是 2200 MHz。改为：

- `debug.intelxe.slpc_max 2200`
- 删除 NVRAM `intelxe-gpu-max-mhz`
- `debug.intelxe.disp_boost_mhz 0`、`debug.intelxe.disp_boost_misses 1`、`debug.intelxe.disp_boost_idle_ms 1000`（0.1.7 的 display boost 每次错帧直接拉满 2200 MHz 200 ms，部分等效 0.1.8 的分步提频）
- `debug.intelxe.surfvram_mb 2048`、60 秒后 `debug.intelxefb_psr 2`

见 [`scripts/tune.sh`](scripts/tune.sh) 和 [`scripts/com.local.intelxe.power.plist`](scripts/com.local.intelxe.power.plist)（LaunchDaemon，每 120 s 写一次）。

`tune.sh` 现在按 `/Library/Application Support/IntelXePower/profile` 应用三档电源配置（[`scripts/power-profile.sh`](scripts/power-profile.sh) `cool|balanced|performance` 切换，默认 `cool`）：

| 档位 | EPP | PL1 / PL2 | EET | GPU 上限 / 下限 | display boost |
|---|---|---|---|---|---|
| `cool`（默认，办公） | 200 | 15 W / 30 W | 开 | 1200 / 800 MHz | 关（`slpc_profile=1`） |
| `balanced`（原 tune.sh） | 64 | 32 W / 64 W | 关 | 2200 / 1200 MHz | 开（每次错帧 2200 MHz 200 ms） |
| `performance` | 0 | 45 W / 65 W | 关 | 2200 / 1200 MHz | 开 |

`cool` 对应 Linux 的 powersave：EPP 200 + PL1 15 W + GPU 不再被 display boost 钉在 2200 MHz（0.1.7 的 `disp_boost_stats` 显示开机 62 分钟里 boosted 59.8 分钟，这是办公发热的主因）。

**图形界面**：[`app/IntelXePower/`](app/IntelXePower/) 是一个菜单栏 App + 控制中心控件（`ControlWidget`，macOS 26）：菜单栏图标（雪花/闪电/火焰）点开可选 Cool / Balanced / Performance；控制中心里添加「Cool 模式」开关（开 = cool，关 = balanced）。App 只写 `/Library/Application Support/IntelXePower/profile`（`root:staff 664`），LaunchDaemon 通过 `WatchPaths` 监听该文件立即运行 `tune.sh`，不需要 sudo。构建：`app/IntelXePower/build.sh`；安装：`sudo sh scripts/install-power-app.sh`（装 `/Applications/IntelXePower.app`、LaunchAgent、带 WatchPaths 的 LaunchDaemon）。

### 2. HybridPM：MCHBAR PL1/PL2 守护（17/35 W → 32/64 W）

HP EC 会在开机和 S0ix 唤醒后把 PL1 17 W / PL2 35 W 写进 MCHBAR `0x59A0`（00:00.0），而实际生效的是 MSR `0x610` 和 MCHBAR `0x59A0` 的较低者——所以只改 MSR 0x610 没用，CPU 仍被压在 17/35 W。

[`patches/HybridPM/HybridPM-mch.patch`](patches/HybridPM/HybridPM-mch.patch) 在 440 的 HybridPM（PL4 109 W 守护）基础上增加 `enforceMchFloor()`：

- 把 MCHBAR 0x5000 页映射为可写（原来是只读）；
- 每次 `convertHwpOne`（CPU 0，1 秒节流）和 `apply` 时读 `0x59A0`，若未 lock 且 PL1/PL2 低于下限就写回并置 enable 位；
- 下限来自 `debug.hybridpm.pl1_mw` / `pl2_mw`（`tune.sh` 设为 32000 / 64000）；
- `debug.hybridpm.limits` 的 MCHBAR 行增加 `mch_fixes` 和当前 floor。

实测 16 线程：package 39.7 W、P 核 4229 MHz、92 °C、`debug.hybridpm.limits` 显示 `OTHER MAX_TURBO`。

### 3. 0.1.8 官方组件移植到 MTL

上游 0.1.8 的 `IntelXe.kext` **不支持 Meteor Lake**（`xe_platform.cpp` 里只有 BMG-G21 标了 `supported=true`，`mtl()` 没有 tester boot-arg），所以 EFI 里的 `IntelXe.kext` 保持 440 的 0.1.7 MTL 分支。其余官方 0.1.8 组件装到系统：

| 组件 | 版本 | 说明 |
|---|---|---|
| `/Library/Extensions/NMXAccel.kext` | 0.1.8 | 800 ms surface wait（`kSurfGpuWaitMs` 100 → 800）+ **MTL/LNL personality**（见下） |
| `/Library/Extensions/NMXAGDC.kext` | 0.1.5（0.1.8 包内） | 与 0.1.7 代码相同 |
| `/Library/GPUBundles/NVMTLDriverLib.bundle` | 0.1.8 | Metal 驱动（nullmoth 3.0/3.1、framebuffer-fetch overlap 检查、shader-cache 路径修复） |
| `/Library/GPUBundles/nvmtl/*.dylib` | 0.1.8 | Mesa/ANV、Vulkan、编解码库（保留 `nvrm610.conf`、`libmtl_preload.dylib` 等） |
| `/System/Library/Extensions/NVMTLDriver.bundle` | 0.1.8 | 系统卷副本（Safari/WebKit GPU 进程），新 SSV 快照 |
| `/Library/Extensions/IntelXeFB.kext` | 0.1.8（0.1.8 源码 + 440 补丁合并版） | 2026-12-28 重启后验证：2560x1600@120Hz、背光、PSR=2、DC=2、pacing 锁定 vblank、无报错 |
| EFI `IntelXe.kext` | 0.1.7（440 MTL 分支） | 保持不动 |
| EFI `HybridPM.kext` | 0.1.7 + MCHBAR 守护 | 见上 |

**关键修复：0.1.8 官方 NMXAccel 的 Info.plist 只有 BMG 的 PCI ID**（`0xe20b/0xe20c/0xe211/0xe212`），没有 440 版里的 `NMXAccel-IntelXe-MTL`（`0x7d558086` 等）和 LNL personality。直接装 0.1.8 后 NMXAccel 不匹配 8086:7D55 → 不加载 → Metal 加速消失、WindowServer 退回软件渲染（卡顿、液态玻璃和壁纸消失）。[`patches/NMXAccel/Info.plist`](patches/NMXAccel/Info.plist) 把 LNL + MTL personality 加回 0.1.8 的 Info.plist，重签并重建 AuxKC 后恢复。

安装/回滚脚本：[`scripts/install-018.sh`](scripts/install-018.sh)、[`scripts/rollback-018.sh`](scripts/rollback-018.sh)、[`scripts/fix-nmxaccel-mtl.sh`](scripts/fix-nmxaccel-mtl.sh)。详见 [`docs/upgrade-0.1.8.md`](docs/upgrade-0.1.8.md)。

### 4. IntelXeFB 0.1.8 + 440 补丁（已安装并验证）

用 0.1.8 的 `IntelXeFB.cpp` 与 440 的补丁做 3-way merge（`IntelXeBacklight.h`、`IntelXeDmc.h`，以及从已装 0.1.7 二进制反汇编还原的 `IntelXeCursorPlan.h`），编译出 `dist/IntelXeFB-0.1.8.kext`，用 `scripts/install-intelxefb-018.sh` 安装（回滚 `scripts/rollback-intelxefb-018.sh`）。2026-12-28 12:50 重启后 `kmutil showloaded` 显示 0.1.8 已加载：`debug.intelxefb_vrr_stamp=3`、`vrr_stamp_late=0`、`vrr_vbl=1`、`vrr_lfc=1`，`debug.intelxefb_pacing` 显示 `source: vblank interrupt, pipe A, period 8333206 ns (120.001 Hz), timestamps locked`，`dmcinfo` 显示 `psr=2 dc=2`，`blinfo` 显示 `mode mtl-pwm, sets 1, restores 1, errors 0`，开机后无 kernel 报错。0.1.8 的 VRR window / 热插拔 EDID 对这台 eDP 笔记本用不上。

另外用 440 的 `build.py` 编译了 0.1.8 的 `IntelXe.kext`（`dist/IntelXe-0.1.8.kext`，含 LNL/MTL tester personality，但没有 440 的 MTL 补丁，不能用于 MTL，仅作参考）。

### 5. 用户态 opt-in 开关（0.1.8 插件）

`scripts/nvmtl-conf.sh` 写入 `/Library/GPUBundles/nvmtl/nvrm610.conf`（先备份原文件），2026-12-28 在本机 A/B 实测：

| 开关 | 本机结果 | 是否启用 |
|---|---|---|
| `INTELXEDEC_DIRECT=all` | 4K HEVC 60 帧：libavcodec 64.3 fps / 5.72 ms CPU 每帧 → direct 82–94 fps / 2.0–2.3 ms，0 错误 | ✅ 启用（上游默认） |
| `NVMTL_ICB_DGC=1` | `mtl_gpu_icb2` 12 PASS / 0 FAIL（不开时拒绝，exit 2） | ✅ 启用 |
| `NVMTL_SPARSE_TEXTURES=1` + `NVMTL_SPARSE_TIER2=1` | `mtl_sparse` 106/106、`mtl_sparse_buffer` 27/27、`mtl_sparse_tier2` 21/21 | ✅ 启用 |
| `NVMTL_METAL4=1` | `mtl4_e2e all` 50 PASS / 2 FAIL（跨队列 event wait 超时、counter heap resolve 返回 0） | ⬜ 暂不启用 |
| `NVMTL_FENCE_SPIN_US=100` | `mtl_lat` 无可测收益（p50 69.0 vs 68.9 µs） | ⬜ 不启用 |
| `NVMTL_SHARED_VRAM=1` | iGPU 无 BAR1/VRAM window（`debug.intelxe.vram` window 0 MB），不适用 | ➖ |
| `NVMTL_IMPORT_UNALIGNED=1` | 上游记录 6 次运行有 1 次 fault，风险高 | ⬜ 不启用 |
| `ANV_UFENCE=1` | `vkfence_lat` submit→wait p50 52.6 → 28.6 µs、p99 2963 → 339 µs；`vk_smoke`、`vksparse` 117/117 通过，user fence 0 fault | ✅ 启用（`scripts/com.whynusn.anvufence.plist` LaunchAgent 在登录时 `launchctl setenv ANV_UFENCE 1`） |

### 6. GRUB 启动项

内置盘 EFI 分区（disk0s1）已复制 `EFI/OC`（与 U 盘一致，不覆盖 `EFI/BOOT/bootx64.efi`、`EFI/cachyos`、`EFI/Microsoft`）。GRUB 配置在 CachyOS 的 btrfs 分区（disk0s4），macOS 写不了，需要在 CachyOS 里跑一次 [`scripts/add-macos-grub.sh`](scripts/add-macos-grub.sh) 添加 `macOS (OpenCore)` 菜单项（chainload `\EFI\OC\OpenCore.efi`）。

### 7. 诊断与性能测量

- [`scripts/efi-diag.sh`](scripts/efi-diag.sh)：挂载内置/U 盘 EFI 并导出内容。
- [`docs/findings.md`](docs/findings.md)：根因分析（GPU 封顶、PL1/PL2、0.1.8、MTL 支持现状、着色器缓存行为）。
- [`docs/performance.md`](docs/performance.md)：实测数据（错帧率、present 各阶段、着色器编译耗时、系统设置切换耗时）。

### 8. 前期工作（CachyOS 侧，2026-12-25 ~ 12-27）

分区、OpenCore EFI（DSDT 补丁、SSDT-DISP、UEFIGraphicsFB、`_CRS` 修复）、离线安装器 U 盘、macOS 安装、440 0.1.7 驱动栈安装、GRUB 简化（3 项菜单）、内置 EFI 的 FAT32 损坏修复——详见 [`docs/efi-and-boot.md`](docs/efi-and-boot.md)。原始文件已从 CachyOS 的 btrfs 分区 `/home/wangyu/src/hp-xegfx/` 只读提取到 [`linux/`](linux/)：`PLAN.md`、`rounds/`（round-00 ~ round-27）、`scripts/`（41 个脚本）、`acpi/`（DSDT 各阶段版本、`SSDT-DISP.dsl`、原始 SSDT）、`reports/`（SysReport、EDID、Linux 基线）、`logs/`。大块安装器暂存目录和含序列号的 `config.plist`/OpenCore 日志/SMBIOS dump 未收录，见 [`linux/README.md`](linux/README.md)。

## 目录

```
docs/                 诊断、性能、0.1.8 升级说明、0.1.8 内核 MTL 移植调研
TODO.md               上游优化在本机的适配清单（已生效 / 待适配 / 不适用）
linux/                前期 CachyOS 侧工作：PLAN、rounds、脚本、DSDT/SSDT、SysReport、日志
scripts/              安装/回滚/修复/GRUB/诊断/tune.sh/LaunchDaemon
patches/HybridPM/     HybridPM MCHBAR PL1/PL2 守护源码补丁
patches/IntelXeFB-0.1.8/  IntelXeFB 0.1.8 + 440 合并补丁与还原头文件
patches/NMXAccel/     0.1.8 Info.plist（含 MTL/LNL personality）、800 ms 补丁脚本
dist/                 构建好的 kext（HybridPM、NMXAccel、IntelXeFB 0.1.8、IntelXe 0.1.8）
```

## 已知限制

- 上游 0.1.8 的 `IntelXe.kext` 不支持 MTL，0.1.8 的两项内核态修复（`MEMORY_CAT_ERROR`、display boost 分步提频）拿不到；440 的 MTL 补丁闭源，只能等作者更新或逆向重写。
- 这套栈的 Metal 层是 CPU 侧翻译（AIR → SPIR-V → Intel ISA）：每个新着色器变体首次编译 0.5–1.5 s（缓存后 0.1–0.3 ms），系统设置每个面板是独立 ExtensionKit 进程，热切换约 36–400 ms，达不到 Apple Silicon 原生水平。
- 内核态 MTL 移植仍在进行：`blackrion/intelxe-mtl`（0.1.8 + MTL bring-up，分支 `mtl-bringup`）已实现 M1a/M1b（平台描述、系统内存路径、xelpg PAT/MOCS、MTL LRC、GuC/HuC 固件），M2（ANV/Metal）、M3（内屏）、M4（媒体/电源）仍是设计稿；本机已用 MacKernelSDK + 固定固件编译出 `IntelXe.kext` 0.1.8（含 `IntelXe-MTL` personality 0x7d558086），但未安装到 EFI（会失去 440 0.1.7 已有的显示/媒体支持）。

## 许可

本仓库自己的脚本、文档和补丁为 MIT。`dist/` 里的 kext 与 `patches/` 里的上游代码来自 `intel-gpu-macos-driver`（PolyForm Noncommercial 1.0.0 / LGPL-3.0 等，见上游 `LICENSE`、`NOTICE`）和 440 仓库，保留各自许可。
