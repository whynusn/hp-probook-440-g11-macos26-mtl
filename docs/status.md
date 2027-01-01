# 当前状态快照

> 最后更新：2026-12-31 17:00。完整历程见 [`journey.md`](journey.md)，旋钮细节见 [`diagnostics.md`](diagnostics.md)。

## 一句话

blackrion 0.1.8 MTL 栈 + p5 别名直渲 + txn_early（修复版）+ **12-31 全新 Mesa 工具链基线（LLVM 23.1.7 构建，A/B 与 prod9 持平：拖动 68.4 vs 73.5 flips/s，空窗 0%）** 日常运行中。核心目标：稳定 90 fps / 90% 原生，冲 110+ fps。

## 当前驱动栈（12-28 21:09 起）

| 组件 | 版本/分支 | 位置 | 说明 |
|---|---|---|---|
| `IntelXe.kext` | blackrion `mtl-smooth`（0.1.8 + iGPU surfvram + WsLowLat + WSprio + SysPool） | EFI `EFI/OC/Kexts`（OC 注入） | 内核核心不在 AuxKC |
| `IntelXeFB.kext` | blackrion `mtl-smooth`（MTL PWM 背光、光标 SAGV/DDB 水位、可读诊断） | `/Library/Extensions` | |
| `NMXAccel.kext` | blackrion `mtl-smooth`（800 ms wait + txn/async 旋钮 + phase 4） | `/Library/Extensions` | |
| `NMXAGDC.kext` | blackrion 0.1.8 | `/Library/Extensions` | |
| `NVMTLDriver.bundle` | blackrion 重编（`-DNVMTL_DESC_DEFAULT_BUFFER=1`，含 p5 别名渲染，UUID `9B0E6262`） | `/Library/GPUBundles` + SSV `/System/Library/Extensions` | 官方 translator 不重签 |
| `HybridPM.kext` | 0.1.7（440）+ MCHBAR PL 守护 | EFI | 不动 |
| EFI IntelXe.kext 的换装 | `wslowlat-deploy.sh`（自提权，备份 `.bak-<ts>`） | ESP | 改前必须备份 |

## 生效的旋钮

- **`nvrm610.conf`**（`/Library/GPUBundles/nvmtl/`）：`INTELXEDEC_DIRECT=all`、`NVMTL_ICB_DGC=1`、`NVMTL_HITCH_MS=1`、`NVMTL_P5=1`（A/B 判决保留）、`NVMTL_MEM_POOL=0`（12-31 判决：raw VkDeviceMemory 池化在 imported-pages 模型不安全，见 pitfalls）。已移除：`NVMTL_SPARSE_*`（翻车）、`NVMTL_BG_XLATE=0`（12-31 判决：按需同步翻译让 WebKit 等重度进程持续卡顿，空闲 53→24 flips）。
- **LaunchAgent**：`ANV_UFENCE=1`（ANV 直读环境变量）。
- **`tune.sh`**（LaunchDaemon 每 120 s 重设）：按 `IntelXePower` profile 三档（默认 `cool`）；固定项含 `irq_wake=1`、`sync_spin_us=200`、`intelxefb_flip_first=1`、**`nmxaccel_async_no_wait=1`**（12-30 新增）。
- **NVRAM**：`intelxe-irqfilter=1`。
- **`xetune-boot.sh`**（LaunchDaemon，每 boot）：`jobtime=1`、`fw_hold=1`、schedcensus 旗标、`sys_pool_zero=0`。
- **坏帧修复**：`debug.nmxaccel_sv_demote=0`（tune.sh 持久化；MTL UMA 上降级经济学反相，拖动期 CPU 读会退化写者）。
- **txn_early=1**（tune.sh 持久化；挂死根因已修：槽位 busy 保持到 flip 落地；NMXAccel UUID DDBF19A9，旧二进制备份 `.bak-*`）。
- **自恢复监控**：`launchctl submit -l txnwatch`（root 常驻，翻转冻结 ≥6s 且 WS 自旋 ≥40% CPU → 抓栈 + 自动关回 txn_early）。
- **已知危险旋钮**：`debug.nmxaccel_txn_early=1` 会挂死 WindowServer——保持 0。

## 测量基线（最近一次整轮，12-30 15:00 boot）

| 指标 | 阶段 1 基线（12-27） | 当前 |
|---|---|---|
| mark（WS 等帧） | 4.6–7.7 ms（0.1.7 栈，11-15 ms 总 present） | **5.8–7.8 ms**（WsLowLat 后；轻负载 4.47 ms） |
| present 全程 | 11–15 ms → ~74 fps 上限 | 8.9 ms（take 15 µs + mark 4.0 + flip 4.8，SCHEDCENSUS 稳态） |
| 出帧率 | 15–18% 错帧（~74 fps） | 恒 60 fps（present 8.9 > 8.3 ms 帧预算，gap 16.73 ms） |
| 大分配（HITCH-SUM ≥1 MB） | 6.7–11.1 ms / 15.4% 占比 | **2.36 ms（-69%）/ 5–8.7%** |
| 中断送达 | 17.2 ms 均值 | 10.2 ms（65–75% <100 µs） |
| 发布（isync ioctl） | 268 ms/s | 8 ms/s |

**剩余瓶颈结构**：worker fence 等待 55–68% 墙钟 = GPU 批时间链（folded copy 16 MB/帧 + 双写是最大头）→ phase 5 主攻。

## 下一步（核心目标：稳定 90 fps，冲 110+）

12-31 主线索更新：
- **fetchorder taint：已根治并上机验证**。指纹两步定位：渲染路径 hash 漏了 compute（补 f5cdce1），第二次触发抓到真指纹 module 5e17ff7c（WindowServer，CoreImage 拼接 ci_* 滤镜图的 compute kernel）。修复 ae1a5ac：compute dispatch 本就是独立 encoder item、per-draw barrier 本就正确排序它，删除 cs_reach 的 taint-all 分支、只 taint 当前绑定 buffer（渲染管线自身写内存的 taint 保留）。23:48 boot 验证：driver 10292ba2 + 回滚版 translator 全部在位，全 boot 日志 0 条 "tainting all fetch draws"，无新 WS watchdog 报告，空闲 flips 52/s，aircache 11523 条不变（零重翻译）。
- **memalloc 高频分配（池化撤后的正确解法）**：空闲 55 次/s 的 staging image 分配（0.3-0.9 ms/次，占墙钟 5-12%）。安全做法在 **heap-texture 池层**（驱动已有该层且工作正常："15 placed new, 1 recycled, 10 parked"），或 Mesa 侧 anv_allocator 的系统内存 suballocation——不动 raw VkDeviceMemory。
- **fetch A/B 判决（CSAG-3）**：fetch 屏障不是主瓶颈（关掉 GPU 时间不变、且黑块复现），**排除**。瓶颈钉死在：GPU 合成本体 ~10 ms/submit + WS 单核 CPU + memalloc 高频分配。
- 翻译器 result_id 修复（3d2155d）已验证但已回滚下机：150k 行 27.74s→15.55s（1.78×），2303 测试零回归；后台翻译线程 16 MB NSThread 栈（GCD 512KB 在 15k 链式块爆栈）。上机后出现台前调度高频闪烁（因果未证实），止损回滚旧版（闪烁版存 .bak-1231-broken）。重部署前置：aircache 真实巨输入（37MB .ll）新旧差分校验 + 闪烁场景复测。parse 侧平方级（split_source_body_blocks 每块重建类型表）仍未修。
- 设置面板热启动 5 s = 独立的 ExtensionKit 问题，待专项排查。

## 01-01 凌晨轮（闪烁两步验证 + P5=0 实验 + 卡顿定性）

- **闪烁行为学（用户观察）**：掠过程序坞闪、空闲高频闪、拖动窗口瞬间止闪并维持一段时间；闪烁内容 = 完整旧帧（用户认可「旧帧」定性）。
- **频率假设排除（有传感器级证据）**：`debug.intelxe.freq_manual=2200` 钉死后闪烁依旧。注意 `debug.intelxe.freq` 读数（2850）不可信、钉死后也不动；真读数在 `debug.intelxe.sensors`（act/req/RP0/RPn）。
- **错帧排除为闪烁根源**：async_no_wait=1 时 flips=vbl_due=59.8/s（全部挂上 vblank 截止）但 vbl_miss 率 ~86%——错帧是流畅度问题的引擎（单帧合成 ~13ms > 8.3ms/120Hz 预算），不是闪烁根源（闪烁依旧）。
- **PSR 正式排除**：`debug.intelxefb_psr` oid 不存在（sysctl 全枚举无 intelxefb 系键）——PSR 从未启用；tune.sh 对不存在 oid 的写是静默跳过，不报错。
- **头号嫌犯 = p5，已部署实验**：系统卷驱动二进制 strings 钉死说明串 `p5: composites render into the scan-out buffer (NVMTL_P5=1)`——合成直接画进面板正在扫描的同一缓冲，旧状态被扫到 = 完整旧帧闪现；拖动时重画风暴瞬间盖掉旧状态 = 止闪。已按回滚手册将 conf `NVMTL_P5 1→0`（.bak-p5exp 备份），01:31 boot 验证：p5 接管横幅消失、taint 修复版驱动原位（10292ba2）、performance 档自动恢复、翻转器为回滚版。**闪烁判决待用户回报**。注意 phase-4 标记层照常运行（p4_marks ~100/s，census 仍报 scan-out buffer only）——P5=0 关的是「合成入扫描缓冲」，不是 phase-4。
- **点击巨慢定性（Safari/Clash Verge；Firefox 秒开 → 网络排除）**：gt_reset=0、job 超时 0、驱逐 0——无崩溃无重置；卡住窗口 GPU 58→96% 满载爬升、memalloc 685→1556/5s——首次点击触发全量重建风暴，被 ~13ms/帧合成速度拉长到几十秒，热状态后秒回。根 = 合成单帧成本，与 90fps 目标同根。
- **空闲翻转画像**：空闲 flips 70-116/s；mode0 下翻转无 vblank 截止对齐（vbl_due 仅 ~54/s）；Capy 应用自身是最大 churn 源（其 GPU 进程 56% CPU + WS 43%）——今后测量必须考虑该污染。
- **p5 双缓冲：实现、两轮部署、判决（结构性放弃）**：kext 侧 pair-bind（selector 3 双槽绑定 + nmxPresent 翻向隐藏槽 + nmxFlipDone 维护 live + pair 强制 stock 完成）与插件侧（NVMTL_P5=2 查 live 渲染隐藏槽）全部落地。第一轮部署暴露几何全零查询 bug（op 0 与 bind 同门槛，全零几何被 kNmxScGeometry 拒 → 插件退回本地轮换 → 每帧画在 live 槽、翻页切到未渲染槽 = 超级闪、拖动也救不回）；修复查询（带真实几何）后日志证实 live 槽正确返回，但 **WindowServer 合成是部分重绘**——未渲染区域 = 新分配缓冲的零填充 = 角落小黑方块，拖动（全屏重绘）才临时盖住。**缓冲互换与部分重绘结构性不兼容，判决：放弃互换**（代码保留在树中，P5=2 门后休眠，现行 P5=0）。用户在双缓冲期间确认「更跟手」——省拷贝的性能收益为真，由脏区拷贝路线兑现。
- **正解定案 = 脏区折叠拷贝**：渲染通道边界即脏区，折叠拷贝只搬脏区矩形（小变化趋零成本，全屏变化回全屏成本）；不碰 kext、无换页风险。下一步实施。
- **切换卡顿账本（balance 档实测）**：切换瞬间 memalloc 冲到 40.3% 墙钟（~480 次/s 大块 VRAM 分配），呈现全管线 ~19.7ms/帧（mark ~15.7 + flip ~4）→ ~50fps 天花板，突发期错帧率 ~95% → 动画掉到几帧。GPU 本体 62-80% 占用——**卡在分配与排队，不是渲染饱和**。主攻：分配churn 的安全池化（回收时清残留 IOSurface 页绑定再入池；naive 池化已证伪 4×）。
- **部署簿记（01-01）**：aux kc 在数据卷 `/Library/KernelCollections/`（install.sh recipe：`-B/-S` 基缓存 + `--repository /Library/Extensions`；先前用系统卷路径的两次失败即此因）。系统卷驱动 = 带 pair 代码的修复版（P5=0 休眠，b7840bd473894273）；NMXAccel = 带 pair 支持的新版（aux kc 已重建验证）。备份：kext.bak-p5pair、kc.bak-p5pair、conf .bak-p5exp/-p5pair/-p5test/-p5fix、nvmtl 日志快照 ×2（pair 两轮）。回滚：conf 改 0/1 + 重启即回安全态；`ssv-install --uninstall` 兜底。
- **txn_early 持久化第二次实锤 + 修复**：xetune-boot.sh 的就绪等待查的是 IntelXe 的 `debug.intelxe.jobtime`，而 nmxaccel 系 oid 由 NMXAccel 注册（更晚）——写早被丢。**已修**：等待条件改为 `jobtime && nmxaccel_flips` 双确认（01-01），下次 boot 自动生效；运行时值按需用卡片补。
- **脏区拷贝路线的现实核查**：IOSurface 框架在本 OS 无任何 Damage API（公开头与私有符号皆无）——「读 WS 的脏区」不可行。剩余脏区来源（录制命令缓冲里的 scissor/绘制包围盒）复杂且不可靠。
- **双缓冲黑方块的第二、第三根因（复盘）**：除部分重绘外，①present-without-composite（WS 频繁重 present 未重新合成的表面，翻页照样切到另一槽 = 旧帧/零帧闪现；idle 翻页 70-116/s vs 合成远低频，失步是常态）；②outcome-(c)（p4 未接管的帧，pass 写页后备镜像）的折叠拷贝仍指向槽 1，而翻页显示槽 2（从未被画 = 黑）。两洞皆有已知修法（mark 携带每合成序号、翻页只在序号前进时切槽；(c) 路由拷贝到 p5tb），且若 CA 合成本身是全帧则修完即可用——但两次黑屏教训后，**复活双缓冲仅在分配池化落地后作为可选实验**，主线先打分配。
- **下一步主攻 = 分配churn 安全池化（设计要点）**：churn 主体 = WS 建毁 IOSurface 时插件为每个新表面分配的 ~10MB VRAM 渲染目标（imgnew==memalloc 1:1）；池化可省 ~0.6ms/次（切换突发 ~480/s ≈ 29% 墙钟）。约束：这些内存会被绑进表面的 IOSurfaceDeviceCache（p4 机制），naive 池化实测 4× 恶化——设计必须回答「回收时如何清除死表面的绑定」（候选：页离后入池 / take 时强制解绑 / 只池化从未入绑定的内存类），实施前先读 kernel 侧 NVResource/IOSurfaceDeviceCache 生命周期。新旋钮 NVMTL_MEM_POOL=2（安全模式），1 保持禁用。
- **日志保全**：/tmp/nvmtl.log 每轮 cp 到 ~/.capy/work/nvmtl-<boot>-<时刻>.log（本轮 nvmtl-2348boot-0119.log 5008 行）。
- **优化备料（13ms 合成战役的源码定位）**：全部源码在手——kext 的 flip/scan-out 机制在 `nullmoth/kexts/NVRM/accel/nvrm-accel.cpp`（nmxaccel_flips 计数点 = "frames flipped to (PLANE_SURFLIVE showed their scan-out buffer)"）；插件的发布/折叠/池化在 `nvmtl_vk.c` + `NVMTLEventSync.m`。三个具体结论：
  1. **MEM_POOL=1 简单池化已被源码注释证伪**（nvmtl_vk.c nvh_pool_enabled）：staging 内存分配后才被 import 进 IOSurface，池化的 handle 回收时带着死 surface 的内核页绑定，实测 per-submit GPU 时间 4×——所以 conf 里 MEM_POOL=0 是对的，不是遗留错误。安全池化需要 take 时强制重绑或在 IOSurface/纹理层池化，待设计。
  2. **发布路径自带乱序检测且零命中**：`nvmtl_surface_out_order`（NVMTLEventSync.m）统计 staleout（发布了已被更新的写）与 outoforder（旧像素覆盖新像素）——闪烁时代（P5=1、HITCH_MS=1 在位）两个计数全程为 0，折叠/发布路径没发过旧内容。旧帧来源仍是 p5 的「直写扫描缓冲 vs 面板扫描」竞态，P5=0 的 folded copy 路径按栅栏走是干净的。
  3. **P5=0 的代价实锤**：每帧多一次整屏 folded copy（代码路径 `g_scanout_copies`；P5=1 时 `g_p5_frames` 直写免拷贝）。治本候选 = **p5 双缓冲**：渲染进非显示的 scan-out 缓冲 + vblank 换页（kext 侧已有 2-3 个 scan-out 缓冲与 flip 机制），无拷贝也无竞态。ANV 侧每-draw 屏障（~13 万/5s）在 Mesa genX 层，改动面大，单独评估。
- **闪烁判决（02:08 用户回报）：p5=0 后不闪** —— P5=1 直写扫描缓冲与面板扫描的竞态实锤为闪烁根源（频率/PSR/发布乱序/翻译器全部排除在先）。**现行配置固化为 P5=0**（闪烁已灭，代价 = 每帧整屏 folded copy）。正式修复方向 = p5 双缓冲（渲染进非显示缓冲 + vblank 换页），兼具免拷贝与无竞态，动刀点：kext `nvrm-accel.cpp` flip 侧 + 插件 `nvmtl_vk.c` p5 侧。P5=0 期间的 13ms churn 窗口含拷贝成本；p5 双缓冲落地后应回到 P5=1 的水平且不闪。

## 未完成与观察项

- **台前调度/WPS 闪烁判决**：回滚 + taint 修复双生效后的用户目验（只有人眼能判）。
- **新 translator 重部署**：先 aircache 37MB .ll 真实输入差分校验（修复版 vs 旧版输出），再上机。
- **翻译器 parse 侧平方级**：split_source_body_blocks 每块重建类型表——旧 translator 在机期间，冷缓存遇 Spotlight 级巨库仍可能极慢。
- **WS watchdog 复发预案**：若再现冻结/击杀，立即 `sample WindowServer` 主线程定位递归点（A5F15C7F 定性：忙死非锁死，栈尾三帧递归循环 ×15 未定名）。
- **午夜空闲工况复测**：23:48 boot 空闲 HITCH-SUM gpu 等待 ~12 ms/present、cmd.draw ~43k/s（昨日健康同工况 0.99 ms / 10-12k/s）——疑似锁屏/动态壁纸渲染工况不同，待实际使用 + 拖动测试同工况复测定性。
- **MPS 管线编译 SIGABRT**（Spotlight/mediaanalysisd）：0.1.8 插件/翻译器独立问题，未修。
- **phase 5 + txn_early + 新 Mesa 的最终稳态对比测量**（需要与 12-30 的 73.5 同桌面状态对照）。
- **设置面板热启动 5 s** 专项（ExtensionKit）。
- **Spotlight 映射 7 个 1 GB mesa-shared-state ROM 表**：缓存膨胀疑点，待评估。
- **txnwatch 自恢复监控**：原脚本只存 /tmp 已丢失、无副本。它防的 txn_early 挂死已在 driver 根治，OS watchdog 本就自动拉起 WS；如需最小自恢复监控需重新定义，不盲目重建。

## 回滚手册

| 场景 | 操作 |
|---|---|
| 插件（NVMTLDriver）异常 | `sudo ~/.capy/work/ssv-mtl/ssv-install.sh --uninstall`（回最后一个 sealed 快照）+ 重启 |
| EFI IntelXe.kext 异常 | ESP 上 `.bak-<ts>` 备份换回 + 重启 |
| 新栈整体回滚 | `sudo bash ~/.capy/work/blackrion/tools/mtl/xe-mtl.sh rollback --apply`（ESP 挂 `/Volumes/NO NAME`）+ 重启 → 440 0.1.7 栈 |
| p5 单项回退 | `nvrm610.conf` 里 `NVMTL_P5=0` + 重启 |
