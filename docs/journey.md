# 修复历程（时间线）

本机从零装机到把流畅度逼近原生水平的完整历程，按时间顺序叙述：每个阶段做了什么、为什么、**试过哪些方向（包括失败的与撤销的）**、遇到什么意外、最终结果和数字。

> 速查：只查某个坑 → [`pitfalls.md`](pitfalls.md)。当前装了什么、旋钮怎么配 → [`status.md`](status.md)。怎么测量 → [`diagnostics.md`](diagnostics.md)。补丁文件与构建 → [`../patches/README.md`](../patches/README.md)。

---

## 目录

- [阶段 0 · CachyOS 侧前期（12-25 ~ 12-27）](#阶段-0--cachyos-侧前期12-25--12-27)
- [阶段 1 · 基线诊断与第一波修复（12-27 晚 ~ 12-28 凌晨）](#阶段-1--基线诊断与第一波修复12-27-晚--12-28-凌晨)
- [阶段 2 · 0.1.8 用户态升级（12-28 白天）](#阶段-2--018-用户态升级12-28-白天)
- [阶段 3 · blackrion 0.1.8 MTL 内核栈 bring-up（12-28）](#阶段-3--blackrion-018-mtl-内核栈-bring-up12-28)
- [阶段 4 · 新栈流畅度追击（12-28 晚 ~ 12-29）](#阶段-4--新栈流畅度追击12-28-晚--12-29)
- [阶段 5 · 流畅度四刀（12-29 深夜 ~ 12-30 下午）](#阶段-5--流畅度四刀12-29-深夜--12-30-下午)
- [阶段 6 · Phase 5：合成直渲 scan-out buffer（12-30 下午起）](#阶段-6--phase-5合成直渲-scan-out-buffer12-30-下午起)
- [阶段小结总表](#阶段小结总表)

---

## 阶段 0 · CachyOS 侧前期（12-25 ~ 12-27）

**目标**：在一台 HP ProBook 440 G11（Core Ultra 5 125H / Meteor Lake / Arc 8086:7D55 / 2560×1600@120Hz）上装出可日常使用的 macOS 26.7。

**路线选择（试过的方向）**：

| 方向 | 结论 |
|---|---|
| WhateverXe | 不支持 Xe-LPG，排除 |
| WTLIntelGfx / XeGfx | i915 移植，MTL 只有 tester 报告，排除 |
| CoreUltraGraphics | 只有探测 kext，排除 |
| intel-gpu-macos-driver 官方 | 以 B580 独显为主，LNL 有分支，MTL 无，排除 |
| macbox（虚拟机） | 不满足裸机需求，排除 |
| **440 的 0.1.7 黑苹果栈** | 同款 125H / 7D55 唯一有实机验证的路线，✅ 采纳 |

**装机过程（1–27 轮，全部在 CachyOS 侧完成）**：

- btrfs 在线缩容腾出 150 GB APFS；不动 Windows 与 EFI。
- OpenCore 1.0.8 + SMBIOS MacBookPro16,2。前 23 轮的关键坑：
  - **Recovery 镜像版本不对**：macrecovery 默认给 Sequoia 15.4，驱动 kext 的 MinKernel 25.x 全被跳过 → 换 Tahoe 26.7 镜像。
  - **内核在 ApplePS2Controller 之后确定性冻死**：二分排除 PS2 kext、RTL8111、EC 的 ACPI 访问、XHCI 隐藏等，第 14 轮（去 XHCI-unsupported、停用 UEFIGraphicsFB、对齐 440 装机配置）后活到用户态。
  - **`PC00._CRS` 4G 以上 MMIO 窗口倒挂**（SA NVS 表 M64B/M64L）→ 静态 `_CRS` 补丁修掉（必要但不充分）。
  - **缺 `_HID="display"` 设备节点** → `SSDT-DISP` + `UEFIGraphicsFB`，安装器 GUI 出现。
- **校园网认证过不去** → 放弃联网恢复，做离线安装器：`InstallAssistant.pkg`（18.38 GB，校验一致）。
- 安装完成、0.1.7 栈装好、GRUB 简化为 3 项菜单、内置 EFI 的 FAT32 损坏修复。

**产出与详情**：[`efi-and-boot.md`](efi-and-boot.md)；原始脚本/ACPI/日志在 [`../linux/`](../linux/)。

---

## 阶段 1 · 基线诊断与第一波修复（12-27 晚 ~ 12-28 凌晨）

系统能跑起来之后，第一轮系统级诊断发现两个"出厂自带"的坑。

### 坑 1：GPU 被锁在 1450 MHz

440 栈的 `tune.sh` 为防 PL4 限频把 `debug.intelxe.slpc_max` 写死 1450，NVRAM 里还有 `intelxe-gpu-max-mhz=1450`；实测 RP0 是 2200 MHz 而 act 长期 1450。

**修复**：`slpc_max 2200`、删除 NVRAM 行 → act 恢复 1950–2200 MHz（throttle `0x0d000100`，PL4 间歇限频，属 EC 行为）。

### 坑 2：HP EC 把 PL1 17 W / PL2 35 W 写进 MCHBAR

MSR `0x610` 明明写着 32/64 W，但实际生效的是 **MSR 0x610 与 MCHBAR `0x59A0` 的较低者**；HP EC 每次开机和 S0ix 唤醒都会把 17/35 W 写回 0x59A0。**只改 MSR 完全无效**——这是当时最容易走错的方向。

**修复**：[`HybridPM`](../patches/HybridPM/README.md) 在 PL4 守护基础上加 `enforceMchFloor()`：MCHBAR 0x5000 页改可写映射，每次 HWP 换算时读 0x59A0、低于下限就写回。下限 `debug.hybridpm.pl1_mw/pl2_mw`（32/64 W）。结果：16 线程 package 39.7 W、P 核 4229 MHz、`OTHER MAX_TURBO`。

### 基线测量（之后的每一步都对照这套数字）

- present 各阶段（`debug.nmxaccel_present_us`）：mark 4.6–7.7 ms + flip 5–6.5 ms = **11–15 ms/帧 → ~74 fps 上限**，错帧 15–18%。
- 着色器首编：管线 168 次共 138.3 s（中位 0.78 s、p90 1.13 s）；系统设置面板冷切 3–5 s。
- 结论：CPU 翻译层（AIR→SPIR-V→Intel ISA）+ Meteor Lake + Liquid Glass 的固有结构成本，不是单个开关的问题。

**产出**：[`findings.md`](findings.md)、[`performance.md`](performance.md)、`scripts/tune.sh` + 电源三档（`cool/balanced/performance`，cool 对应 Linux powersave：EPP 200、PL1 15 W、GPU 1200 MHz）。

---

## 阶段 2 · 0.1.8 用户态升级（12-28 白天）

**目标**：保留 440 的 MTL 内核（0.1.8 官方 `IntelXe.kext` 不支持 MTL），把上游 0.1.8 的**用户态组件**全部升级。

### 坑 3：0.1.8 官方 NMXAccel 没有 MTL PCI ID（最大的意外）

装完 0.1.8 重启：卡顿、液态玻璃和壁纸消失、WindowServer 316% CPU。**根因**：0.1.8 官方 `NMXAccel.kext` 的 Info.plist 只带 BMG 的 PCI ID，不匹配 8086:7D55 → NMXAccel 不加载 → Metal 加速消失，WindowServer 退回软件渲染。

**修复**：把 440 0.1.7 版的 MTL/LNL personality 加回 0.1.8 的 Info.plist（[`patches/NMXAccel/`](../patches/NMXAccel/README.md)），ad-hoc 重签 + 重建 AuxKC → NMXAccel 0.1.8 正常加载，`MetalPluginName=NVMTLDriver`。

### 其余升级项

- **IntelXeFB 0.1.8 + 440 补丁 3-way merge**（含从已装 0.1.7 二进制反汇编还原的 `IntelXeCursorPlan.h`——440 未公开该头文件）：12-28 12:50 重启验证通过（120Hz、背光 mtl-pwm、PSR=2、pacing 锁 vblank）。
- **0.1.8 官方 NMXAccel 二进制的 surface wait 是 100 ms**（0.1.7 为 800 ms）→ 二进制 patch 改回 800（后来 blackrion 栈源码直接改）。
- **用户态 opt-in 开关 A/B**（写 `nvrm610.conf`，`ANV_UFENCE` 因 ANV 直读环境变量走 LaunchAgent）：

| 开关 | 结果 | 判决 |
|---|---|---|
| `INTELXEDEC_DIRECT=all` | 4K HEVC 64.3 fps / 5.72 ms → **82–94 fps / 2.0–2.3 ms**，0 错误 | ✅ 启用 |
| `NVMTL_ICB_DGC=1` | `mtl_gpu_icb2` 12/12 PASS | ✅ 启用 |
| `NVMTL_SPARSE_TEXTURES/TIER2` | 全部测试通过（见阶段 4 的反转） | ✅ 先启用 |
| `ANV_UFENCE=1` | submit→wait p50 52.6→28.6 µs、**p99 2963→339 µs**，0 fault | ✅ 启用 |
| `NVMTL_METAL4=1` | 50 PASS / **2 FAIL**（跨队列 event wait、counter heap resolve） | ⬜ 不启用 |
| `NVMTL_FENCE_SPIN_US=100` | `mtl_lat` 无可测收益（p50 69.0 vs 68.9 µs） | ⬜ 不启用 |
| `NVMTL_SHARED_VRAM=1` | iGPU 无 BAR1/VRAM window | ➖ 不适用 |
| `NVMTL_IMPORT_UNALIGNED=1` | 上游记录 6 次运行 1 次 fault | ⬜ 不启用 |

- **电源管理 GUI**：`IntelXePower` 菜单栏 App + 控制中心控件。小坑：pluginkit 要求 widget extension 有沙盒（加只读写 profile 目录的例外）；App 只写 profile 文件，LaunchDaemon `WatchPaths` 触发 `tune.sh`。

**产出**：[`upgrade-0.1.8.md`](upgrade-0.1.8.md)、[`../TODO.md`](../TODO.md)、`dist/NMXAccel.kext`、`dist/IntelXeFB-0.1.8.kext`、`app/IntelXePower/`。

---

## 阶段 3 · blackrion 0.1.8 MTL 内核栈 bring-up（12-28）

**动机**：0.1.8 内核态修复（`MEMORY_CAT_ERROR` 修复、display boost 分步提频、wa audit 等）被 440 闭源 MTL fork 卡住。调研结论：[`blackrion/intelxe-mtl`](mtl-kernel-0.1.8.md)（`mtl-bringup`，单 commit `7dcc9ed`）是 0.1.8 源码 + MTL bring-up，M1a/M1b（平台、系统内存路径、PAT/MOCS、LRC、固件）已实现，M2（ANV/Metal）/M3（IntelXeFB）/M4（媒体 GT）是设计稿。

### 第一次 stage3 实机启动（意外的全景）

把当时能编出来的 0.1.8 MTL bundle 装上 EFI + `/Library` 重启，一次暴露了四个问题：

1. **亮度无法调**：blackrion 的 IntelXeFB 只实现了 DP AUX 背光，本机面板用 MTL PWM（`BXT_BLC_PWM_CTL` 0xC8250/0xC8350）。
2. **~6.6 fps**：`surfvram=0`——上游把 iGPU 强制关 surfvram，每个窗口 surface 都走系统内存上传（8958/20480 次提交）。**iGPU surfvram 是 440 0.1.7 fork 的私有补丁**（`sys_pool`/`sys_flat_ccs` 路径），blackrion 还没有。
3. **WindowServer 被看门狗杀**（40 s 无响应）。
4. Spotlight `MPSLibrary::MPSKey_Compile → MTLReportFailure` SIGABRT、`debug.intelxe.sensors` 读数异常。

→ `xe-mtl.sh rollback --apply` 回滚到 0.1.7 栈。附注：MPS SIGABRT 在 0.1.7 栈同样出现 → **0.1.8 用户态插件/翻译器的独立问题**，不是 blackrion 内核特有。

### 补齐 M3 + M2/M3，第二次 stage3 成为日常

- **M3 部分**：把 440 合并版 IntelXeFB 的 MTL PWM 背光整套装进 blackrion IntelXeFB（[`IntelXeFB-mtl-pwm-backlight.patch`](../patches/blackrion-mtl/README.md)）。
- **M2/M3**：iGPU surfvram——`xeSurfAdopt` 在 iGPU 上分配 pinned 系统内存 BO（WC），`svCopyBo` 走 CPU 拷贝，去掉 ioctl/capability 的 `isDgfx` 门（[`IntelXe-iGPU-surfvram.patch`](../patches/blackrion-mtl/README.md)），`build.py --surfvram 2` 默认开启。
- **12-28 21:09 第二次 stage3 重启 → 成为日常系统**。

---

## 阶段 4 · 新栈流畅度追击（12-28 晚 ~ 12-29）

新栈第一天：**85% 错帧、~30 fps**、展开控制中心/拖窗口时画面上下左右跳动。热缓存后仍 25.8 Hz。

### 第一波根因（五个，一次定位一次修）

1. **NMXAccel surface wait 100 ms**（blackrion 源码 `kSurfGpuWaitMs=100`，官方 release 二进制反汇编是 800）：冷缓存编译一帧 100–800 ms，100 ms 超时后 present 把还在被 GPU 写的 scan-out buffer 翻上屏 → 撕裂。实测新栈 `mark_timeouts=347`（旧栈 8 次）。→ 改 800 + `debug.nmxaccel_surf_wait_ms` 注册。
2. **translator 被重签 → spvcache 全失效**：spvcache key 是 translator 文件 sha256；重签把 `c3aaddbd…` 变成 `8970f84a…`，163 个官方缓存条目全部用不上 → 冷缓存编译风暴。→ 换回官方原文件（**从此立规矩：不重签 translator**）。
3. **descriptor-buffer 模型默认值缺失**：官方 release 是 `RELEASE=1 DESC_DEFAULT=buffer` 构建；重编插件加 `-DNVMTL_DESC_DEFAULT_BUFFER=1`（不加 RELEASE 以保留 `ANV_UFENCE=1` 和诊断）。
4. **cool 档 display boost 被 slpc_max 钳在 1200**：boost 试了清不掉错帧（`ineffective 31`、`held 20630`）后进 hold-off。→ 新增 `debug.intelxe.disp_boost_max_mhz`（boost 自己的上限，cool 档设 RP0 2200）。
5. **IntelXeFB 光标平面缺 SAGV/transition 水位 + DDB 水位检查**（UMA 光标 plane 的 `CUR_WM_SAGV/TRANS`、`CUR_WM1..5` 没写）。

→ **stage3c（22:06）+ stage3d（22:32）部署**。stage3d 还解决了一个意外：**沙盒 WebKit GPU 进程加载不了 `/Library` 的插件**（`deny(1) file-map-executable`，Safari/Clash Verge GPU 进程 200% CPU 软件渲染）→ 插件复制进系统卷 `/System/Library/Extensions/NVMTLDriver.bundle`（SSV 快照），`/Library` 副本改名 `NVMTLDriverLib.bundle`。

### 第二波：CPU 侧诊断 → surface 纹理缓存

WindowServer `sample`（23:05）显示主线程墙钟 **24% 卡在 surfvram import ioctl**：WS 每帧都重新 `newTextureWithDescriptor:iosurface:plane:` 包装同一批 IOSurface（同一 surface 指针包装 2 万多次），插件只缓存私有镜像。→ **强引用 LRU（16 条）**（[`NVMTLDriver-surface-texture-cache.patch`](../patches/blackrion-mtl/README.md)）。

重启验证（12-29 00:29 前）：缓存命中 8000+，imports 从 ~57/s 降到个位数，帧率升到 ~47 fps。

### 第三波：完成中断延迟（dispatchlat）

passtime（逐 pass GPU 计时）证明 **GPU 工作量很小**（WS 每帧 5–13 pass 共 0.95–1.4 ms）；jobtime（内核逐 job 计时）拆开 mark ~11.7 ms：batch 1.9 ms，但「batch 完成 → 中断被处理」平均 **10.6 ms（max 752 ms）**。→ 四项对策（NVRAM `intelxe-irqfilter=1` + `irq_wake` + `sync_spin_us` + `flip_first`），重启验证：`irq->waiter 609 µs → 21.4 µs`（28 倍），99.96% 的中断在过滤程序里提前唤醒等待者。

**意外**：换 IntelXe.kext 后首次启动卡在 HP logo（verbose 都没出）——事后确认是**换 kext 后首启的偶发固件/OC 问题**（EFI 里就是新 kext 且随后正常启动）。对策：改 EFI 前留 `.prev` 备份，卡 logo 先等 10 分钟再断电。

**坑：sparse 纹理的反转**——阶段 2 开启的 `NVMTL_SPARSE_TEXTURES/TIER2`（测试全过）在真实负载下翻车：翻译器拒绝 `sparse_color::resident()` shader，`iconservicesagent` 图标重建**每次开机循环 5–15 分钟 100% CPU**（18 次拒绝，杀进程才停）。→ 从 conf 移除两个 SPARSE 行，重建 1.5 分钟正常结束。**教训：跑分测试全过 ≠ 真实负载无坑**；稀疏纹理收益未知、代价明确，不再开。

### 并行小项与撤销项（12-29 凌晨）

- **WSprio**（内核，`2c5b737`）：WindowServer 非媒体队列 GuC HIGH 优先级 → mark 5.83→**4.47 ms**（轻负载）。
- **CASyncFix**（Lilu 插件）：装上后**负优化**（WS CPU 45→166%、mark 5→14 ms，取消背压后 WS 空转）→ 禁用，文件保留。
- **presentcost2**（txn_early + async_no_wait）staged：`txn_early=1` 后实测**会挂死 WindowServer** → 保持 0；`async_no_wait` 的 A/B 留待后续。
- **dirty-mark 批量化**：评估后**不做**（要改 Mesa→kext 三层，EFI 风险，收益 +1–2 fps，性价比不成立）。
- 社区参考：同款 125H 的 bayernliga123（90Hz 67.9% 准时帧）、samwu07（拖动 58–60 fps）——说明本机的目标（90+ fps）在那代硬件上属于"没有先例"，得自己一路量过去。

---

## 阶段 5 · 流畅度四刀（12-29 深夜 ~ 12-30 下午）

凌晨起做无人值守的多路工作，目标直指「90% 原生性能、稳定 90fps+」。

### 深夜诊断链：把中断延迟钉死到队列优先级

jobtime 逐作业计时（2113 个作业）测得：exec→guc 14.2 µs、guc→ring 253 µs、batch 1.4 ms（全健康），**批结束→中断送达 17.2 ms（均值，峰值 2.4 s）**——正常应 50–200 µs。

根因链：NVMTL 插件**有意**把系统 UI 排除在 GuC low-latency hint 之外（上游 2026-11-09 加的：当时 6 次运行 3 次 `MEMORY_CAT_ERROR` + GT 复位）；而 `launchctl setenv NVMTL_GUC_LOW_LATENCY=1` 根本到不了 WindowServer（LaunchDaemon 装了也无效）——hint 无法从用户态补上。

### 第一刀：WsLowLat（commit `30a6c34` → 仓库 d881e6c）

内核 exec-queue create 分支强制：WindowServer 非媒体队列 `props.lowLatency = 1`。顺带修了一个坑：**`debug.intelxe.ws_prio` / `ws_lowlat` 的 SYSCTL_INT 一直只定义、从未进 `sysctl_register_oid()` 列表**——本库不用 section 注册，每个 oid 要手写注册行，所以之前 ws_prio 的旋钮根本不存在（功能靠默认值硬生效）。

实测（03:00 boot）：mark **9.4–11.5 → 5.8–7.8 ms**（-35–40%）；->irq 17.2 → 10.2 ms（直方图双峰：65–75% <100 µs 健康，4–8% ≥33 ms；RC6=0 把大尾巴砍一半）。

**判决后的排除项（负结果也值得记）**：中断不丢（30895 次 fallback 唤醒里只有 40 次真丢）；->irq 大尾巴大半是 jtCollect 的测量伪影（全局单时间戳，稀疏作业的完成被下一个无关中断记账）；direct submission 对稀疏提交无效（它省提交侧，而 app 完成侧本来不慢）；`sync_spin_us` 200→2000 µs mark 无变化（7.2→7.8 ms，噪声内）；RC6 与 mark 无关。

### 第二刀：event 队列折叠（commit `cb10978`）

SCHEDCENSUS（旗标文件开关的诊断）发现：WS 提交 128–135 parts/s（60 fps 下 **1.25 part/帧**），submission worker 每部分 fence 等待 ~2.2 ms（占墙钟 40%）；稳态 present 全程 take 15 µs + mark 4.0 ms + flip 4.8 ms = **8.9 ms > 120 Hz 帧预算 8.3 ms → 恒定 60 fps**（gap 精确 16.73 ms）。~25% 的帧分裂成 2 个 part 是 mark 均值被抬高的主因。

根因：Metal event 等待在记录期事件未 signal 时会把命令缓冲分裂成两次提交；已有折叠只盖 `self_` 和 `held`，当生产者是**同队列更早已提交的 cb**（CA 帧间用 event 做围栏的常见形态）时白白分裂。→ 队列级 promise 注册表（生产者 commit 时发布 `(event, ≥value)` 承诺，同队列等待折叠不分裂；跨队列不折叠——GuC 不保证跨队列 FIFO）。预期 parts/frame 1.25→~1.0、mark 4.0→~2.5 ms。稳态下 WS 无 event 流量所以对帧率无感，属防御性修复。

### 第三刀：SysPool（commit `5b904a3`）+ zero 坑

释放的 16 MB 表面背对象整体入池复用，省掉每次 6–9 ms 的物理掩码分配 + 4k 页 DMA 映射。`sys_pool_stats`：hits≈gives≈**100% 复用**、102 项 189 MB、0 淘汰。

**坑（最有意思的一个）**：默认 `sys_pool_zero=1` 在 WC 内存上 bzero+flush 16 MB 实测 **~20 ms/次，比 Fresh 分配（6–9 ms）还贵**——池在 zero=1 下不仅无效，还更慢，HITCH-SUM 的 memalloc 占比不降反平（15.4%）。→ `sys_pool_zero=0` 后：HITCH-SUM 大分配 **7.6–8.5 → 2.36 ms（-69%）**、占比 15.4% → **5–8.7%**，用户确认「确实稍微改善了卡顿」。安全性论证：池化背对象的旧内容在 GPU 写完前不可能上屏或被读（writer fence → mark → flip 顺序；CPU 读走 IOSurface 页面）。

### 第四刀：诊断自动化

`xetune-boot.sh`（LaunchDaemon）每 boot 自动开 jobtime/fw_hold/schedcensus 旗标 + `sys_pool_zero=0`——测量不再依赖手动开。

### wsprio=0 A/B：无收益，撤销

14:25 boot 关 HIGH 优先级：exec→guc 305 vs 321 µs 无改善、ring start 408 vs 226 µs **更差**、发布占比反升 → 撤销（HIGH 保留）。教训：优先级这块已经饱和，别再动。

### present 路径的事实判决（决定 phase 5 的方向）

用户问「当前是 flip 翻转还是拷贝？」——答案是**两者都有**：最终上屏是 flip（显示引擎直扫 scan-out buffer，零拷贝）；**但 WS 合成渲染进 IOSurface-backed image 后，同一提交里 folded copy 16 MB 到 scan-out buffer**——每帧 ~48 MB 内存流量，拷贝约占批时间（1.2 ms）的 0.5–1 ms，fence 等待链（worker 55–68% 墙钟）的大头就是它。

**15:00 小结**：四刀已部署；mark 9.4–11.5 → 5.8 ms；大分配 6.7–11.1 → 2.36 ms；发布 268 → 8 ms/s；剩余大头 = GPU 批时间（拷贝 + 双写）与 WS/CA 的帧生产节奏。

---

## 阶段 6 · Phase 5：合成直渲 scan-out buffer（12-30 下午起）

**方向**：把合成渲染目标从 IOSurface-backed image 换成 scan-out buffer 上的别名 VkImage——渲染直接写 buffer，**每帧 16 MB folded copy 消失**（预期批时间 -40%、内存流量 -33%）。CPU 读回退不用新做：p4 的内核 page-off 机制本来就会「CPU 锁时把帧从 scan-out buffer 1:1 拷回页面」，而 p4 的 PITCH guard 保证了 `dec.p4=YES ⇒ row==pitch`，1:1 前提自动满足。

**设计（在 `nullmoth/plugin` 里，`NVMTL_P5` 旋钮门控默认关）**：

- 绑定 scan-out buffer 成功时创建**别名 VkImage**（复用现成 `nvmtl_vk_image_create_buffer_alias`，LINEAR tiling、render+sampled 用途，绑 buffer 的内存）。
- phase 4 engaged 时把 composite 纹理的 `_i`（nvk_image）整体换成别名——渲染 pass（`nvmtlBuildPass` 的 col[0]）、采样器、pass 记录全部自动跟随；原 image 存 `_origI`。
- fold 路径检测「pass 已直写 buffer」→ **跳过自拷贝**；p4 mark 被 refused/hold 时自动回退「别名→页面」回拷，CPU 读始终正确。
- 别名 image 的所有权**随 scanbuf 的引用计数走**（任何还在渲染的 part 持 refs，refs 归 0 才销毁）——规避了「drop 早于 part 完成」的 use-after-free；drop 时恢复页面 image，原 image 零泄漏。

**实现与部署**：三个文件六处改动（NVMTLObjects.h/.m、NVMTLEventSync.m），编译 0 error（UUID `9B0E6262`），preflight 0 failure，`NVMTL_P5=1` 写进 conf，`/Library` 后备副本同步，新 boot snapshot blessed（12-30 15:2x）。

**A/B 判决（12-30 晚，两次重启对照）**：同一测量协议（90 s 采样器 + 用户 15 s 拖动，读 `debug.nmxaccel_flips` 速率）：

| 配置 | 拖动 flips/s（最佳 16 s 窗） | 主观 |
|---|---|---|
| **p5 ON** | **52.5** | 与此前"差不多或更好" |
| p5 OFF | 35.2 | 用户："稍微还更卡" |

**p5 保留开启**：客观 +50% 与主观一致。机制层数据（p5 boot）：20000+ 帧直渲、0 复退（无 level/slice/resolve 回退）、0 alias 拒绝、phase 4 marks 照常（25461 marked / 0 refused）、内核无错误、scan-out page-off 正常（copy 失败/超时 0）、**flip 全部准时（pacing late 0，2129 s / 62740 flips）**。剩余观察：合成 part 的 fence 等待 ~4.2 ms（parts 变大后的单 part 往返，per-frame GPU 时间与 p5 前相当）；拖动 flips ~52/s 的上限来源（CA 生产节拍 vs present 管线）待组合配置下复测。

---

## 阶段小结总表

| 阶段 | 时间 | 关键动作 | 关键数字变化 |
|---|---|---|---|
| 0 装机 | 12-25~27 | OpenCore 27 轮排查、离线安装器 | 0 → 可用系统 |
| 1 基线 | 12-27~28 | GPU 解封顶、MCHBAR PL 守护、基线测量 | 1450→2200 MHz；74 fps 上限、18% 错帧（基线） |
| 2 升级 0.1.8 用户态 | 12-28 白天 | NMXAccel personality、800ms、opt-in A/B、电源 GUI | 解码 64→82-94 fps；ANV_UFENCE p99 2963→339 µs |
| 3 blackrion bring-up | 12-28 | stage3 两次：回滚→补 PWM 背光 + iGPU surfvram → 日常 | 6.6 fps → 日常可用 |
| 4 流畅度第一轮 | 12-28 晚~29 | 五根因修复、stage3c/d、纹理 LRU、irqfilter、WSprio | 85% 错帧→47 fps；irq->waiter 609→21 µs；mark 11.7→4.5 ms |
| 5 四刀 | 12-29 深夜~30 | WsLowLat、event fold、SysPool+zero=0、诊断自动化 | mark 9.4-11.5→5.8；大分配 →2.36 ms（-69%）；恒 60fps 的结构定位 |
| 6 phase 5 + 坏帧修复 | 12-30 | 别名直渲（判决保留）+ sv_demote=0（拖动期降级反噬的根因修复） | 拖动 flips 35.2→52.5→**73.0/s**；坏帧空窗 -80%；消每帧 16 MB folded copy |

坏帧 root cause 的完整分析见 [`badframes.md`](badframes.md)。

## 阶段 6 续 · txn_early 挂死的根因修复（12-30 晚）

presentcost2 的 `txn_early`（事务在 flip arm 时完成，不等上屏）是解锁 CA 生产节拍的正路，但一开就挂死 WindowServer（桌面冻结、WS 自旋 64% CPU、flips 冻结）。

**根因（12-30 晚复现定位）**：第一版实现把事务完成（`signalTransactionInterrupt`）和槽位释放（`nmxFinish` 清 busy）都放在 arm 时——SkyLight 的呈现循环失去唯一的背压（stock 流程里事务要等 flip 上屏才完成），事务瞬间完成 → 无限重呈现 → 自旋冻结。

**修复**：事务照常在 arm 时完成（`nmxPresent` 里直接 signal），但**槽位保持 busy 直到 flip 真正落地**——完成回调（`nmxFlipDone` 的 retire 路径）只做簿记（清 busy、接手排队帧、计数），不再发第二次信号。背压回归：下一个 present 在 busy 期间排队（深度 2，`async_no_wait`），丢弃最旧帧。

**结果**：挂死不复现（稳定运行 + 拖动测试），拖动 73.5 flips/s、空窗 5%、**0 丢帧 0 排队 0 迟到**。主观判定"一丝进步"，保留并持久化（tune.sh）。

**剩余瓶颈的诚实定位**：present 循环 ≈ CA 编码（~8-10 ms，Apple 侧，占 WS CPU ~75%）+ present/mark（~3-4 ms，已优化到位）。73/s 的上限来自 CA 编码吞吐；本机还能动的：翻译器状态发射（~4%）+ Mesa 每 draw（~4%）≈ 73 → ~78-80。90 fps 稳定需要 CA 编码成本实质下降（Apple 侧）——设置面板热启动 5 s 是独立的 ExtensionKit 生成问题，另行排查。

> 未完成的线头（网络/蓝牙/亮度等杂项与共享缓存评估）见 [`status.md`](status.md) 的「未完成与观察项」。

## 12-31：全新工具链基线 + 三个真相

**Mesa 工具链重建与基线部署**。原构建环境（mesa 源码、LLVM/clang、cmake、meson、Python 3.10+、pkg-config）在机器重置时全部丢失，12-31 用校园网 + clash 代理（节点换到快节点后 1.5 MB/s）重建：ycm-core 的 x86_64-apple-darwin LLVM 23.1.7（876 MB，SHA 校验）+ SPIRV-Tools 4.370 + SPIRV-LLVM-Translator v23.1.4 + libclc（vulkan triple，llvm-ar 替换 + strip-convergence-intrinsics 补丁）+ pkgconf + uv/Python 3.12。基线 dylib（prod9 完整配置，58a7fa9b）构建 + 双副本部署 + vk_smoke/mtl_smoke 全过。A/B：拖动 68.4 vs prod9 的 73.5 flips/s（差值在拖动手法噪声内、空窗 0%），判定**与 prod9 持平**。关键验证：LLVM -O2 流水线里 hot-cold splitting 不跑（Apple clang 才默认开），-mllvm -hot-cold-split=false 作为显式保险进 configure.sh。

**三个真相（各花了一次 A/B 才确认）**：

1. **fetch 屏障不是主瓶颈**（CSAG-3 的 A/B）：关 fetch（NVMTL_FBFETCH_WS=0）GPU 时间几乎不变（开窗 10.3 vs 9.1 ms/submit，draw 7 倍差但 GPU 一样），且黑块复现（桌面角落周期性闪黑、Dock 掠过闪烁——与 B580 [[color(n)]] 读零同源）。排除。瓶颈钉死：GPU 合成本体 ~10 ms/submit + WS 单核 CPU + memalloc 高频分配。
2. **NVMTL_BG_XLATE=0（按需同步翻译）是全天候毒药**：它消掉了开机 9 线程翻译风暴（mediaanalysisd 4:48 烧 4:24 CPU），但把 WebKit GPU 这类重度进程变成"每碰新 shader 函数同步卡 13-22 ms"——空闲 53→24 flips。风暴是分钟级、这个是全天候。已撤。
3. **raw VkDeviceMemory 池化在 imported-pages 模型不安全**：staging 内存的页在分配后被内核 import 进 IOSurface（"surface upload (imported pages)"路径），池化复用让新 surface 拿到带着死 surface 页绑定的 memory——gpu/submit 7.6→29.4 ms（4 倍）。已撤（代码保留为 NVMTL_MEM_POOL=1 opt-in）。安全池化层 = heap-texture 池（驱动已有且工作正常）或 Mesa allocator 内部。

**第三个真相才是当天真正的元凶**：下午 WS 加载了某个"无法归因 GPU 写"的 compute kernel（argument buffer/指针写），fetchorder 正确性保护把全进程 fetch 绘制退回**逐三角拆分**——draw 从每帧 ~1 千爆到 ~1.2 万（12 倍）、屏障 1:1 同步涨、gpu/submit 7.6→10.6 ms、整机空闲 53→24-40 flips。会话级粘性，注销重登即恢复（17:05 验证：空闲 64 flips、gpu/submit 0.99 ms）。教训：下午两轮"撤销"（池、BG_XLATE）都在追非主因——正确顺序应是先看 HITCH-SUM 的 cmd.draw 绝对数（一杆见分晓的指标：57k→454k/5s 一眼定位到拆分）。诊断版插件（fo_vhash：taint 时打印 pipeline 模块指纹）已编好未部署，下次触发时定位元凶库，再决定修 cs_reach 归因还是白名单。

**翻译器 O(n²) 复现与定位**（Rust 工具链 USTC 镜像装回）：Spotlight 的 18 MB default.metallib（1837 函数）卡死 55 min 的采样实锤 = split_source_body_blocks 每块重建类型表 + 发射器 result_id 每次 resolve_type+深克隆+rehash。合成复现：150k 行单块 = 17.3 s（~115 µs/行）；15k 链式块直接爆栈（第二个健壮性 bug）。修复设计已有，实施排下次。

**晚间：指纹落网 → 根治 → 上机验证（一次 WS watchdog 双击杀插在中间）**

fo_vhash 第一次抓到 module 00000000——hash 只挂在渲染管线创建路径，compute 没挂；补上（f5cdce1）后第二次触发抓到真指纹 **module 5e17ff7c**（WindowServer）：CoreImage 拼接 ci_* 滤镜图（graph ci_affine_clamp_to_alpha_premul_curve_unpremul_colormatrix）的 compute kernel，"GPU 写无法归因到 buffer" → cs_reach 把全进程 fetch 绘制 taint 成逐三角拆分。修复（ae1a5ac）想明白了再动手：compute dispatch 本就是独立 encoder item，per-draw barrier 本就正确排序它——taint-all 是过度保护，删除分支、只 taint 当前绑定 buffer；渲染管线自身写内存的 taint 路径保留。

同一时段 result_id 修复版 translator（27.74s→15.55s，2303 测试零回归；后台线程 16MB NSThread 栈修爆栈）上机后，用户报告台前调度高频闪烁——**因果未证实**（taint 同时段也活跃），但止损优先：回滚为旧 translator（现行 b8b51c4f，闪烁版存档 .bak-1231-broken）。已知代价：旧版对 Spotlight 级巨库慢（37MB .ll 新版 55s / 旧版分钟级），重部署前先做真实输入差分校验。

**WS watchdog 双击杀（A5F15C7F stackshot 定性）**：20:47:08 与 20:47:57 两次 .spin 击杀，都在 20:42 那次开机的前 5 分钟（冷缓存 + taint + 当时在机的闪烁版 translator）。stackshot 排除死锁：ws_main_thread TH_RUN on-core——WS 进程 40 秒寿命烧 33.5s 用户态 CPU，另一 worker 33.2s（≈1.7 核满载），56 万缺页（翻译/编译负载指纹）；主线程栈尾三帧递归循环 ×15（无符号，未定名）；SecurityAgent ×4（180/130/88/38s）且 turnstile 直接阻塞在 WS 上 = "起→卡→杀→重启"循环。结论：冷缓存重翻译 + taint 拆分把 WS 主线程拖到 CPU 满载，watchdog 40s 无 checkin 击杀。两个放大器均已移除；若再出现，立即 sample WS 主线程定位递归点。

**23:48 boot（taint 修复 + 回滚版 translator）验证**：系统卷两件套 shasum 逐文件核对通过；全 boot 日志 0 条 "tainting all fetch draws"；无新 WS watchdog 报告；空闲 flips 52/s（健康带）；aircache 11523 条不变（缓存命中、零重翻译），load 从 15 回落 3.5。附带观察：午夜空闲 HITCH-SUM gpu 等待 ~12 ms/present、cmd.draw ~43k/s（昨日健康同工况 0.99 ms / 10-12k/s）——疑似锁屏/动态壁纸渲染工况不同，待实际使用复测。另记 21:28 shutdown stall（第一次重启卡关机，后完成）。

> 未完成的线头见 [`status.md`](status.md) 的「未完成与观察项」。
