# HP ProBook 440 G11 · macOS 26 (Tahoe) · Meteor Lake iGPU

HP ProBook 440 G11 上 macOS 26.7 的 Intel Arc 核显（Meteor Lake，8086:7D55）适配与优化记录。从 440 的 0.1.7 黑苹果栈起步，把上游 `intel-gpu-macos-driver` 0.1.8 消费到 Meteor Lake，再切到基于 0.1.8 源码的 `blackrion/intelxe-mtl` MTL 栈，一路把流畅度从「能跑」推向原生水平。本仓库记录**全部历程：装机的坑、每个修复方向（包括失败的）、测量数据与当前状态**。

> English summary: HP ProBook 440 G11 (Core Ultra 5 125H, Meteor Lake, Arc Graphics 8086:7D55) running macOS 26.7. This repo records the Meteor Lake bring-up, the port of upstream `intel-gpu-macos-driver` 0.1.8 to MTL, and a measured journey to native-like UI smoothness: the daily driver is the blackrion 0.1.8 MTL stack with a rebuilt NVMTLDriver plugin (`-DNVMTL_DESC_DEFAULT_BUFFER=1`), the byte-identical official 0.1.8 translator (163-entry spvcache reused), and four smoothness interventions (forced GuC low-latency hint for WindowServer, event-queue fold, SysPool reuse with zero=0, diagnostic automation), plus phase 5: composites rendering straight into the scan-out buffer. The 440 0.1.7 stack remains the rollback target.

## 机器

| | |
|---|---|
| 机型 | HP ProBook 440 G11 |
| CPU | Intel Core Ultra 5 125H（Meteor Lake，model 0xAA，6P+8E+2LPE） |
| GPU | Intel Arc Graphics `8086:7D55`（Xe_LPG，graphics 12.70，media 13.00） |
| 内存 | 32 GB |
| 屏幕 | 2560×1600 @ 120 Hz eDP，HiDPI（UI 1280×800） |
| 系统 | macOS 26.7 (25G229)，SMBIOS MacBookPro16,2 |
| 引导 | OpenCore 1.0.8（U 盘 EFI + 内置盘 EFI/OC 副本，GRUB chainload） |

## 文档地图（按这个顺序读）

| 文档 | 内容 | 什么时候读 |
|---|---|---|
| [`docs/journey.md`](docs/journey.md) | **完整修复历程（时间线）**：装机 → 基线 → 0.1.8 升级 → blackrion bring-up → 流畅度四刀 → phase 5；每个阶段的目标、试过的方向（含失败与撤销）、意外、数字 | 想了解"为什么是现在这个状态" |
| [`docs/pitfalls.md`](docs/pitfalls.md) | 坑与修复速查表：症状 → 根因 → 修复 → 状态，含"判决过不再做的方向"清单 | 遇到症状、或动手前查有没有人踩过 |
| [`docs/status.md`](docs/status.md) | 当前状态快照：栈、生效旋钮、测量基线、待验证项、回滚手册 | 问"现在装的是什么/下一步验证什么" |
| [`docs/diagnostics.md`](docs/diagnostics.md) | 测量手册：每个诊断工具的命令与读法（passtime、jobtime、SCHEDCENSUS、HITCH-SUM、SysPool…） | 要测量时 |
| [`docs/findings.md`](docs/findings.md) | 12-27 基线诊断记录（GPU 封顶、MCHBAR、着色器缓存结构） | 阶段 1 的细节 |
| [`docs/performance.md`](docs/performance.md) | 实测数据与复现命令（按测量主题） | 查历史数字 |
| [`docs/upgrade-0.1.8.md`](docs/upgrade-0.1.8.md) | 0.1.8 用户态升级手册 | 重做升级时 |
| [`docs/mtl-kernel-0.1.8.md`](docs/mtl-kernel-0.1.8.md) | 内核态 MTL 移植调研 + stage3 实机记录 | 内核侧工作 |
| [`docs/efi-and-boot.md`](docs/efi-and-boot.md) | 前期装机（OpenCore 27 轮、离线安装器、GRUB） | 装机复现 |
| [`../TODO.md`](TODO.md) | 上游优化在本机的适配清单（纯核对表） | 对照上游还有什么没消费 |
| [`patches/README.md`](patches/README.md) | 补丁总索引（按组件 + 按修复故事） | 找补丁文件 |

## 当前栈与状态（一句话）

blackrion 0.1.8 MTL 栈（`mtl-smooth`：iGPU surfvram、MTL PWM 背光、800 ms surface wait、光标水位、display boost 上限、WsLowLat、WSprio、SysPool）+ 重编 NVMTLDriver（descriptor-buffer 默认、event 折叠、p5 别名渲染待验证）+ 官方 translator（不重签）。流畅度主链：mark 9.4–11.5 → 5.8 ms、大分配 → 2.36 ms、恒 60 fps 的结构已定位到每帧 16 MB folded copy（phase 5 已部署待重启验证）。细节与回滚见 [`docs/status.md`](docs/status.md)。

## 基线

- 440 的 0.1.7 栈：<https://github.com/Zmr27732-png/HP-ProBook-440-G11-Hackintosh>（`IntelXe.kext` 0.1.7 MTL 分支、定制 `IntelXeFB.kext`、`NMXAccel` 800 ms、`HybridPM` PL4 守护、`tune.sh`、Safari SSV）。
- 上游驱动：<https://github.com/yusufklncc/intel-gpu-macos-driver>（0.1.8，2026-12-07）。
- MTL fork：<https://github.com/blackrion/intelxe-mtl>（`mtl-bringup`，本机分支 `mtl-smooth`）。

## 目录

```
docs/                 历程、坑速查、状态快照、测量手册、基线/性能/升级/内核调研/装机
TODO.md               上游优化适配清单（纯核对表）
linux/                前期 CachyOS 侧工作：PLAN、rounds（round-00~27）、脚本、DSDT/SSDT、SysReport、日志
scripts/              安装/回滚/修复/GRUB/诊断/tune.sh/LaunchDaemon/nvmtl-conf
patches/              补丁（按组件分组，README 有索引）
app/IntelXePower/     菜单栏 App + 控制中心控件（电源三档切换）
dist/                 构建好的 kext（HybridPM、NMXAccel、IntelXeFB 0.1.8、IntelXe 0.1.8）
```

## 已知限制

- Metal 层是 CPU 侧翻译（AIR → SPIR-V → Intel ISA）：每个新着色器变体首次编译 0.5–1.5 s（缓存后 0.1–0.3 ms），系统设置每个面板是独立 ExtensionKit 进程，热切换约 36–400 ms——固有结构成本。
- MTL 没有 Xe2 的 `FFSC_PERCTX_PREEMPT_CTRL`，0.1.8 的 `gpgpu_preempt` CAT 修复被内核强制为 0。
- Spotlight/mediaanalysisd 的 `MPSLibrary::MPSKey_Compile → MTLReportFailure` SIGABRT：0.1.7 与 0.1.8 栈都出现，属 0.1.8 用户态插件/翻译器独立问题，未修。
- 新栈长期稳定性仍在观察；p5（别名渲染）待重启 A/B（验证清单见 [`docs/status.md`](docs/status.md)）。

## 许可

本仓库自己的脚本、文档和补丁为 MIT。`dist/` 里的 kext 与 `patches/` 里的上游代码来自 `intel-gpu-macos-driver`（PolyForm Noncommercial 1.0.0 / LGPL-3.0 等，见上游 `LICENSE`、`NOTICE`）和 440 仓库，保留各自许可。
