# 当前状态快照

> 最后更新：2026-12-30 15:30。完整历程见 [`journey.md`](journey.md)，旋钮细节见 [`diagnostics.md`](diagnostics.md)。

## 一句话

blackrion 0.1.8 MTL 栈 + 四刀优化（WsLowLat / event fold / SysPool / 诊断自动化）日常运行中；**phase 5（合成直渲 scan-out buffer，消每帧 16 MB folded copy）已部署进系统卷并 bless 新快照，等重启验证**。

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

- **`nvrm610.conf`**（`/Library/GPUBundles/nvmtl/`）：`INTELXEDEC_DIRECT=all`、`NVMTL_ICB_DGC=1`、`NVMTL_HITCH_MS=1`、`NVMTL_P5=1`（12-30 新增，等重启生效）。已移除：`NVMTL_SPARSE_*`（翻车）。
- **LaunchAgent**：`ANV_UFENCE=1`（ANV 直读环境变量）。
- **`tune.sh`**（LaunchDaemon 每 120 s 重设）：按 `IntelXePower` profile 三档（默认 `cool`）；固定项含 `irq_wake=1`、`sync_spin_us=200`、`intelxefb_flip_first=1`。
- **NVRAM**：`intelxe-irqfilter=1`。
- **`xetune-boot.sh`**（LaunchDaemon，每 boot）：`jobtime=1`、`fw_hold=1`、schedcensus 旗标、`sys_pool_zero=0`。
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

## 待重启验证（phase 5 A/B 清单）

1. `nvmtl.log` 出现 `p5: ... composites render straight into the scan-out buffer` 与 `p5: N frames rendered straight into scan-out buffers (folded copies skipped)`。
2. `phase 4 summary` 的 marked 计数继续增长（mark 流程不回归）。
3. **CPU 读正确性**：截图 / Dock 预览 / SkyLight capture 内容正确（page-off 路径）。
4. HITCH-SUM 的 GPU 批时间项下降；present 全程 / gap 变化（预期批 -40%）。
5. 画面无异常。回退：conf 里 `NVMTL_P5=0` 重启。

## 未完成与观察项

- **MPS 管线编译 SIGABRT**（Spotlight/mediaanalysisd）：0.1.8 插件/翻译器独立问题，未修。
- **`iconservicesagent` 偶发 100% CPU**：已根治主循环（sparse），偶发生成峰值观察中。
- **翻译器状态发射优化**：`vk_dynamic_graphics_state_copy` / `anv_cmd_buffer_bind_shaders` / `emit_pipe_control` 合计 ~4% WS CPU，Mesa 侧改动大，暂缓。
- **phase 5 部署后的最终稳态对比测量**（zero=0 的手动切换窗口被空闲稀释过，重启后连同 p5 一起测）。
- **杂项（仓库外工具，状态记录用）**：bluetoothd 磁盘补丁（已做，ad-hoc 重签必须记得）；亮度 agent v3（体感待确认）；有线网 en0 无载波、USB 共享网络、WiFi 热点 WPA2（待用户操作排查）。
- **SharedCacheWire 禁用后的功能缺口评估**：未做。

## 回滚手册

| 场景 | 操作 |
|---|---|
| 插件（NVMTLDriver）异常 | `sudo ~/.capy/work/ssv-mtl/ssv-install.sh --uninstall`（回最后一个 sealed 快照）+ 重启 |
| EFI IntelXe.kext 异常 | ESP 上 `.bak-<ts>` 备份换回 + 重启 |
| 新栈整体回滚 | `sudo bash ~/.capy/work/blackrion/tools/mtl/xe-mtl.sh rollback --apply`（ESP 挂 `/Volumes/NO NAME`）+ 重启 → 440 0.1.7 栈 |
| p5 单项回退 | `nvrm610.conf` 里 `NVMTL_P5=0` + 重启 |
