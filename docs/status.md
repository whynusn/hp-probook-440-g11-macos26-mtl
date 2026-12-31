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
- **fetchorder taint（12-31 下午定位的主回归源）**：WS 会话中出现"无法归因 GPU 写"的 compute kernel 时，全进程 fetch 绘制退回逐三角拆分（draw/屏障 ~12 倍，gpu/submit 7.6→10.6 ms，空闲 53→24-40 flips）。**会话级粘性**——注销重登即恢复（17:05 验证：空闲 64 flips、gpu/submit 0.99 ms）。诊断版插件已编好未部署（下次自然重启捎带），触发时打印 pipeline 指纹，再决定修 cs_reach 归因还是按 pipeline 白名单。
- **memalloc 高频分配（池化撤后的正确解法）**：空闲 55 次/s 的 staging image 分配（0.3-0.9 ms/次，占墙钟 5-12%）。安全做法在 **heap-texture 池层**（驱动已有该层且工作正常："15 placed new, 1 recycled, 10 parked"），或 Mesa 侧 anv_allocator 的系统内存 suballocation——不动 raw VkDeviceMemory。
- **fetch A/B 判决（CSAG-3）**：fetch 屏障不是主瓶颈（关掉 GPU 时间不变、且黑块复现），**排除**。瓶颈钉死在：GPU 合成本体 ~10 ms/submit + WS 单核 CPU + memalloc 高频分配。
- 翻译器 O(n²)：合成复现完成（150k 行单块 = 17.3 s，~115 µs/行；15k 链式块爆栈），修复设计已有（跨块共享类型环境 + result_id 免 resolve/clone），Rust 工具链就绪（USTC 镜像），下次做。
- 设置面板热启动 5 s = 独立的 ExtensionKit 问题，待专项排查。

## 未完成与观察项

- **fetchorder taint 元凶定位**：诊断版插件（fo_vhash 日志）已编译未部署，下次自然重启捎带；触发后定位是哪个库的 compute kernel，修 cs_reach 或加白名单。
- **翻译器 O(n²) 修复**：复现 + 剖析完成（emit 侧 result_id 每次 resolve_type+深克隆 + rehash churn；parse 侧 split_source_body_blocks 每块重建类型表；15k 链式块爆栈），修复实施待做（~1-2 h）。
- **MPS 管线编译 SIGABRT**（Spotlight/mediaanalysisd）：0.1.8 插件/翻译器独立问题，未修。
- **phase 5 + txn_early + 新 Mesa 的最终稳态对比测量**（需要与 12-30 的 73.5 同桌面状态对照）。
- **设置面板热启动 5 s** 专项（ExtensionKit）。
- **Spotlight 映射 7 个 1 GB mesa-shared-state ROM 表**：缓存膨胀疑点，待评估。
- **txnwatch 自恢复监控**：重启后未重装（launchctl submit 不持久），下次需要 sudo 时捎带。

## 回滚手册

| 场景 | 操作 |
|---|---|
| 插件（NVMTLDriver）异常 | `sudo ~/.capy/work/ssv-mtl/ssv-install.sh --uninstall`（回最后一个 sealed 快照）+ 重启 |
| EFI IntelXe.kext 异常 | ESP 上 `.bak-<ts>` 备份换回 + 重启 |
| 新栈整体回滚 | `sudo bash ~/.capy/work/blackrion/tools/mtl/xe-mtl.sh rollback --apply`（ESP 挂 `/Volumes/NO NAME`）+ 重启 → 440 0.1.7 栈 |
| p5 单项回退 | `nvrm610.conf` 里 `NVMTL_P5=0` + 重启 |
