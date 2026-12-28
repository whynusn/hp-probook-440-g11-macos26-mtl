# TODO：上游优化在本机的适配清单

对照上游 `intel-gpu-macos-driver` 0.1.8（`docs/ROADMAP.md`、`release/notes-0.1.8.md`、`git diff v0.1.7..v0.1.8`）和本机当前驱动栈，逐项列出哪些已经生效、哪些还没适配、哪些对本机不适用。

图例：✅ 已在本机生效 · 🟡 部分生效 · ⬜ 待适配/待验证 · ➖ 本机不适用

## 本机当前驱动栈

| 组件 | 版本 | 位置 |
|---|---|---|
| `IntelXe.kext` | 0.1.7（440 MTL fork，闭源二进制） | EFI `EFI/OC/Kexts` |
| `IntelXeFB.kext` | 0.1.8（0.1.8 源码 + 440 补丁合并版） | `/Library/Extensions` |
| `NMXAccel.kext` | 0.1.8 + MTL/LNL personality + 800 ms surface wait | `/Library/Extensions` |
| `NMXAGDC.kext` | 0.1.5（0.1.8 包内） | `/Library/Extensions` |
| `NVMTLDriverLib.bundle` | 0.1.8（nullmoth 3.0/3.1） | `/Library/GPUBundles` |
| `nvmtl/*.dylib` | 0.1.8（Mesa/ANV、Vulkan、AV1/HEVC 编解码） | `/Library/GPUBundles/nvmtl` |
| `NVMTLDriver.bundle`（SSV） | 0.1.8 | `/System/Library/Extensions` |
| `HybridPM.kext` | 0.1.7（440）+ MCHBAR PL1/PL2 守护 | EFI `EFI/OC/Kexts` |
| `IntelXeFB-0.1.8.kext` | 同上，安装包备份 | `dist/` |

## 1. 已适配并生效

用户态（0.1.8 包，已装）：

- ✅ **lock V2**（0.1.4）：commit 与执行 worker 不再共用类级锁，18.2 → 11.1 µs/command buffer。
- ✅ **descriptor-buffer 模型**（0.1.5 起默认）：Metal argument buffer / bindless 映射到 ANV descriptor heap。
- ✅ **nullmoth 3.0/3.1**（0.1.8）：System Settings > Displays 打开更快、桌面/视频 WindowServer CPU 更低、Spotlight 着色器缓存崩溃修复、Memoji/锁屏 VFX 修复。
- ✅ **scan-out phase 4**（0.1.8，`debug.nmxaccel_p4_*` 计数器在跑）。
- ✅ **PR #16 framebuffer-fetch overlap 检查 5–15× 提速**（0.1.8，CoreAnimation 网格/字形/模糊 tile）。
- ✅ **PR #16 每个被读取的 surface 都等 app 画完**（0.1.8 NMXAccel，不只前 8 个）。
- ✅ **摄像头 4:2:2 格式**（0.1.8）、**Chromium 157+ GPU sandbox**（0.1.8）。
- ✅ **Safari 硬件视频解码**（0.1.8 nvmtl，`/Library/GPUBundles/nvmtl/intelxedec-webkit` 已存在）。
- ✅ **Zink `anv_state_cache_perf_fix`**、**native Vulkan for games**（0.1.8 nvmtl 库）。
- ✅ **VRR 全速**（0.1.8 NMXAccel，`debug.nmxaccel_vrr_txn=1`）——但 IntelXeFB 还是 0.1.7，见 2.2。
- ✅ **HybridPM MTL**：440 0.1.7 已支持 MTL（0xAA/0xAC，80 MHz scaling、PL4 109 W 守护、EPP 64），上游 0.1.8 反而只加了 Lunar Lake（0xBD），本机无需适配。

内核态（440 0.1.7 已有）：

- ✅ **direct submission**（0.1.5 默认，`debug.intelxe.direct=1`）。
- ✅ **surfvram=2**（`intelxe_surfvram=2`，`debug.intelxe.surfvram=2`，帧从渲染到 scan-out 留在 VRAM）。
- ✅ **0.1.5 的 TLB/绑定修复**（rb8c–rb8f：延迟释放等 VM 的 job、整叶失效、fence、user fence 等）。

## 2. 待适配（TODO）

### 2.1 IntelXe.kext 0.1.8 内核态修复（最大缺口，被 440 闭源 MTL fork 卡住）

上游 0.1.8 的 `IntelXe.kext` 不支持 Meteor Lake：`xe_platform.cpp` 里 `mtl()` 的 `supported` 为 false、没有 tester boot-arg，`missing` 写着缺 `integrated memory path (no VRAM/BAR2), xelpg PAT (5) / MTL MOCS (uc 9), MTL LRC images and workarounds, GSC proxy for HuC, i915 GuC 70.53`。440 的 0.1.7 fork 有 MTL 支持（还多了 `surfvram_ccs`、`sys_flat_ccs`、`sys_pool`、`suspend_d3hot`、`vcs_flush_ccs`、`ws_high_prio` 这些 0.1.8 源码里没有的 MTL 补丁），但它是闭源二进制，拿不到 0.1.8 的内核改动。

- [ ] **CAT error 修复（`MEMORY_CAT_ERROR` type 1）**：`xe_preempt.h`（`gpgpu_preempt`/`ctxpreempt`，compute 只在 command 边界被抢占）、`xe_tlbinval.h`/`xe_tlbinring.h`（tlblite、`tlb_op`，LITE 失效 + GuC CAT error type opt-in + VRAM 先 clear 再还分配器）、`xe_catdiag.h`。0.1.8 在 B580 上 12 次启动 0 fault；本机 0.1.7 首启编译风暴期间已有 1 次 GT reset（`job never started in 5000 ms 1`）和 8 次 800 ms mark timeout。
- [ ] **display boost 分步提频**：`xe_slpcboost.h` 的 XeDispAdapt（`disp_boost_adapt`、`disp_boost_eff_pct`、`disp_boost_eval_ms`、`disp_boost_sustain_ms`、`disp_boost_down_ms`、`disp_boost_hold_ms`、`disp_boost_hold_max_ms`、`disp_boost_step0_mhz`、`disp_boost_step1_mhz`）。0.1.8 在 B580 重模糊页面 90 → 173–177 fps@180 Hz。本机 0.1.7 只有单级 boost（`tune.sh` 设 `disp_boost_mhz=0`、`disp_boost_misses=1`、`disp_boost_idle_ms=1000`，每次错帧直接拉满 2200 MHz 200 ms）。
- [ ] **workaround audit**：`xe_waaudit.h`（`wa_skip`、`ggtt_wa`）——GPU memory table writes、GPU reset 后 render state、sleep step、第二 pipe 电源、GGTT ordering。
- [ ] **其它 0.1.8 内核新增**：`xe_l2flush.h`（`l2flush_fw`、`l2flush_us`）、`xe_waitlat.h`（`sync_spin_us`、`waitlat_stats`）、`ds_wmb`、`dumpexec`、`execlog`、`g2h`、`hwconfig`、`irq_wake`、`sensors_raw`、`vcs_busy`、`dispcheck`、`build`、`default_lrc`。

可行路线（按推荐顺序）：

1. **把 440 0.1.7 的 MTL 支持移植进上游 0.1.8 源码**：在 `xe_platform.cpp` 给 MTL 标 `supported=true` + `testerBootArg`，对照 440 0.1.7 二进制补齐 integrated memory path、xelpg PAT/MOCS、MTL LRC/workarounds、GSC proxy for HuC、MTL 固件（`mtl_guc_70.bin`、`mtl_huc_gsc.bin`、`mtl_gsc_1.bin`、`mtl_dmc.bin`）以及 440 的 `surfvram_ccs`/`sys_flat_ccs`/`sys_pool`/`suspend_d3hot`/`vcs_flush_ccs`/`ws_high_prio`。做成后 0.1.8 的内核修复全部到手，且以后能跟上游升级。
2. 找 440 仓库作者要 MTL 分支源码或 0.1.8 版 fork。
3. 直接二进制补丁 0.1.7（不现实：0.1.8 的修复是成块新代码）。

### 2.2 IntelXeFB 0.1.8（合并版已安装并实机验证）

- [x] 试装 `dist/IntelXeFB-0.1.8.kext`（0.1.8 源码 + 440 补丁 + 还原的 `IntelXeCursorPlan.h`）：`sudo sh scripts/install-intelxefb-018.sh`，回滚 `sudo sh scripts/rollback-intelxefb-018.sh`。2026-12-28 12:50 重启后 `kmutil showloaded` 显示 `io.github.yusufklncc.IntelXeFB (0.1.8)` 已加载；2560x1600@120Hz 正常、背光 `mtl-pwm` 正常（sets 1 / restores 1 / errors 0）、PSR=2、DC=2、无 kernel 报错。
- [x] **VRR stamp 修复**：`debug.intelxefb_vrr_stamp=3`、`vrr_stamp_late=0`、`vrr_vbl=1`、`vrr_lfc=1` 已出现；`debug.intelxefb_pacing` 显示 `source: vblank interrupt, pipe A, period 8333206 ns (120.001 Hz), timestamps locked`。
- [x] **pacing**（`IntelXeFBPacing.h`、`intelxefb_pacing`）、**scaler late detach**（`intelxefb_scaler_late_detach=0` 默认）、**wa_skip**（`intelxefb_wa_skip=0` 默认）、**gpuscale**（`intelxefb_gpuscale=0` 默认，opt-in `nvram intelxefb-gpuscale=1`）。
- ➖ 不适用：`edidhpd`（热插拔 EDID 重读，eDP 内屏无热插拔）、第二 pipe（pipe B，单屏）、multi-head NMXAccel（`nmxheads=1`，单屏）、v0.1.9-test1 的 5120×2880 HiDPI backing（4K 面板才需要）。

### 2.3 用户态 opt-in 开关（0.1.8 已装，未在本机测过）

写进 `/Library/GPUBundles/nvmtl/nvrm610.conf`（或进程环境变量 + `NVMTL_PROCESS_ENV=1`）：

- [ ] `NVMTL_METAL4=1`（Metal 4 layer：commit feedback、depth/stencil、跨 command buffer 的 pass、acceleration structures；上游未在 B580 跑过）。
- [ ] `NVMTL_ICB_DGC=1`（GPU-encoded ICB / DGC，减少 draw 数；实验性）。
- [ ] `ANV_UFENCE=1`（ANV user-fence completion，跳过中断→syncobj→唤醒）。
- [ ] `NVMTL_FENCE_SPIN_US=100`、`NVMTL_IMPORT_UNALIGNED=1`、`NVMTL_SHARED_VRAM=1`。
- [ ] `NVMTL_SPARSE_TEXTURES=1` / `NVMTL_SPARSE_TIER2=1`。
- [ ] `NVMTL_DB_KEEP=0`、`NVMTL_DB_BUFOFF=0`。
- [ ] `NVMTL_SCANOUT_READBACK=1`（phase 4 截图出现旧帧时的回退开关）。
- [ ] `NVMTL_YUV422=0`（关掉摄像头 4:2:2 格式）。
- [ ] `INTELXEDEC_DIRECT=h264,hevc,av1,vp9`：当前 `nvrm610.conf` 里是 `INTELXEDEC_DIRECT=0`（440 0.1.7 的配置，为 MTL 关掉了 direct Vulkan Video decode）→ 试开 direct 路径（0.1.5+ 优化，Safari 硬件解码）。

### 2.4 其它

- ➖ 不适用：BAR window / `bar_revoke`（iGPU 无 BAR2/VRAM window）、ASPM（iGPU）、HDMI、`debug.intelxefb_vrr_window`（默认 0）、Level Zero / SYCL / IGC（compute 栈，未支持 MTL）、SSDT-ARCOFF 三级表（iGPU 不用）、Lunar Lake HybridPM。

## 3. 建议顺序

1. 试装合并版 `IntelXeFB-0.1.8.kext`（低风险，可回滚）→ 验证 VRR stamp / pacing / 光标。
2. 用户态 opt-in 开关 A/B（`NVMTL_METAL4`、`NVMTL_ICB_DGC`、`ANV_UFENCE`、`INTELXEDEC_DIRECT`）——只改 conf/环境变量，可逆。
3. 内核态：把 440 0.1.7 的 MTL 支持移植进上游 0.1.8 源码（最大收益：CAT 修复 + display boost 分步提频 + wa audit）。
