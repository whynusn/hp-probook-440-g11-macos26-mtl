# TODO：上游优化在本机的适配清单

对照上游 `intel-gpu-macos-driver` 0.1.8（`docs/ROADMAP.md`、`release/notes-0.1.8.md`、`git diff v0.1.7..v0.1.8`）和本机当前驱动栈，逐项列出哪些已经生效、哪些还没适配、哪些对本机不适用。

图例：✅ 已在本机生效 · 🟡 部分生效 · ⬜ 待适配/待验证 · ➖ 本机不适用

## 本机当前驱动栈

2026-12-28 21:09 起日常系统是 **blackrion 0.1.8 MTL 栈**（`xe-mtl.sh stage3`，bundle 在 `~/.capy/work/build-mtl-bl/bundle`）；旧的 440 0.1.7 栈保留为回滚目标（`xe-mtl.sh rollback --apply`）。

| 组件 | 版本 | 位置 |
|---|---|---|
| `IntelXe.kext` | 0.1.8 blackrion MTL（`mtl-smooth`：iGPU surfvram + MTL PWM 背光 + display boost 上限） | EFI `EFI/OC/Kexts` |
| `IntelXeFB.kext` | 0.1.8 blackrion MTL（PWM 背光 + 光标 SAGV/DDB 水位 + 可读诊断） | `/Library/Extensions` |
| `NMXAccel.kext` | 0.1.8 blackrion（800 ms surface wait + `debug.nmxaccel_surf_wait_ms`） | `/Library/Extensions` |
| `NMXAGDC.kext` | 0.1.8 blackrion | `/Library/Extensions` |
| `NVMTLDriver.bundle` | 0.1.8 blackrion 重编（`-DNVMTL_DESC_DEFAULT_BUFFER=1`）+ 官方 0.1.8 translator（`c3aaddbd…`，字节一致）+ 官方 `nvmtl-air-dis` | `/Library/GPUBundles` |
| `nvmtl/*.dylib` | 0.1.8（Mesa/ANV、Vulkan、AV1/HEVC 编解码）+ `nvrm610.conf` + 163 个 `c3aaddbd` spvcache | `/Library/GPUBundles/nvmtl` |
| `HybridPM.kext` | 0.1.7（440）+ MCHBAR PL1/PL2 守护 | EFI `EFI/OC/Kexts` |
| `NVMTLDriverLib.bundle` | 已移除（新栈用 `/Library/GPUBundles/NVMTLDriver.bundle`，`NVMTLDriver.use-library` 存在） | — |
| `IntelXeFB-0.1.8.kext` | 旧栈合并版，安装包备份 | `dist/` |

## 0. blackrion 0.1.8 MTL 栈（2026-12-28 21:09 起）已消费的上游优化

内核态（blackrion 0.1.8 源码 + 本仓库 `patches/blackrion-mtl/` 补丁）：

- ✅ **0.1.8 内核全部修复/新增**：VRR timing、`xe_waaudit`（`wa_skip`/`ggtt_wa`）、`xe_l2flush`（`l2flush_fw`）、`xe_waitlat`（`sync_spin_us`/`waitlat_stats`）、`ds_wmb`、`ctx_policies`、`exec_tlb_dep`、`range_inval`、`ggtt_inval_wait`、`hugepages`、`irq`/`irq_wake`、`rc6`/`rc_yield`、`media_slpc`、`vcs_single`、`video`、`sensors_raw`、`catdiag`/`catpatch`、`dumpexec`/`execlog`、`g2h`、`hwconfig`、`default_lrc` 等（`debug.intelxe.build: rc018d`）。
- ✅ **display boost 分步提频**（`xe_slpcboost.h` XeDispAdapt）：`disp_boost_adapt=1`、`disp_boost_misses=1`、`disp_boost_ms=200`、`disp_boost_idle_ms=400`、`disp_boost_mhz=0`、`slpc_profile=0`（cool 档也开）。**本仓库追加** `debug.intelxe.disp_boost_max_mhz`：cool 档 SLPC 持续上限 1200 MHz，display boost 自己的上限 RP0 2200 MHz（只在错帧时触发、自适应分步、无效自动 hold-off）。
- ✅ **iGPU surfvram / system pool**（M2/M3，`mtl-uma-surfvram`）：`surfvram=2`，系统内存 backing（`allocSys` + `DmaMap`，WC pinned），`svCopyBo` CPU 拷贝，`debug.intelxe.surfvram=2`。
- ✅ **MTL PWM 背光**（M3，`mtl-pwm-backlight`）：`debug.intelxefb_blinfo` mode `mtl-pwm`。
- ✅ **IntelXeFB 0.1.8**：VRR stamp 修复（`vrr_stamp=3`、`vrr_vbl=1`、`vrr_lfc=1`）、pacing、scaler late detach、wa_skip、gpuscale（opt-in）、光标 SAGV/transition 水位 + DDB 水位检查（`mtl-smooth`）。
- ✅ **NMXAccel 0.1.8**：800 ms surface wait（`debug.nmxaccel_surf_wait_ms`，blackrion 源码原为 100 ms，官方 release 二进制是 800 ms）、VRR timing（`vrr_txn=1`）、phase 4 scan-out、PR #16 每个被读 surface 都等 app 画完。
- ➖ **CAT error 修复（`gpgpu_preempt`）**：MTL 没有 Xe2 的 `FFSC_PERCTX_PREEMPT_CTRL`，`IntelXe.cpp:1171` 对 `graphicsVerx100 < 2000` 强制 `gGpgpuPreempt = 0`；`debug.intelxe.gpgpu_preempt=0`。0.1.7 栈同样为 0，本机未再出现 CAT fault。

用户态（0.1.8 插件 + 本仓库构建）：

- ✅ **descriptor-buffer 模型默认**：`NVMTLDriver` 用 `-DNVMTL_DESC_DEFAULT_BUFFER=1` 重编（官方 release 是 `RELEASE=1 DESC_DEFAULT=buffer`；不加 `RELEASE` 以保留 `ANV_UFENCE=1` 与诊断）。app 进程默认 buffer 模型（CPU per draw 低 4–29%），WindowServer 保持 classic。
- ✅ **官方 0.1.8 translator 字节一致**（sha256 `c3aaddbd…`，不重签）：复用 `/Library/GPUBundles/nvmtl/spvcache` 里 163 个官方 0.1.8 缓存条目，消除重启后的冷缓存编译风暴（spvcache key = translator 文件 sha256）。
- ✅ **nullmoth 3.0/3.1**、**PR #16 framebuffer-fetch overlap 检查 5–15×**、**Safari 硬解**（`intelxedec-webkit`）、**摄像头 4:2:2**、**Chromium 157+ GPU sandbox**、**Zink/Vulkan**、**Metal 4**（opt-in，`mtl4_e2e` 50 PASS / 2 FAIL，暂不启用）。
- ✅ **用户态 opt-in**：`INTELXEDEC_DIRECT=all`、`NVMTL_ICB_DGC=1`、`NVMTL_SPARSE_TEXTURES=1`、`NVMTL_SPARSE_TIER2=1`、`ANV_UFENCE=1`（见 2.3）。
- ✅ **沙盒 WebKit GPU 进程的 Metal 驱动**（stage3d）：blackrion stage3 把插件放 `/Library/GPUBundles/NVMTLDriver.bundle` + `NVMTLDriver.use-library`，`com.apple.WebKit.GPU`（Clash Verge/Safari）的沙盒禁止 mmap `/Library`，加载失败 → 软件渲染 200% CPU。改为系统卷副本（`/System/Library/Extensions/NVMTLDriver.bundle` = blackrion 插件 + 我们的 Mesa + 官方 translator）+ `/Library` 副本改名 `NVMTLDriverLib.bundle`、删 `use-library` → NMXAccel 发布 `MetalPluginName="NVMTLDriver"`（系统卷）。
- ✅ **cool 档 display boost 改用 plain lease**（stage3d）：adaptive 规则在本机（错帧由 present 相位决定）总判 ineffective 并 hold-off；cool 设 `disp_boost_adapt=0`，每次错帧续 200 ms 的 RP0 2200 lease，错帧停止 200 ms 后回 slpc_max 1200。
- ⬜ **MPS 管线编译失败**（Spotlight/mediaanalysisd `MPSLibrary::MPSKey_Compile → MTLReportFailure` SIGABRT）：440 0.1.7 栈同样出现，属 0.1.8 用户态插件/翻译器独立问题，未修。
- ⬜ **iconservicesagent 100% CPU**：新栈上仍持续（RenderBox `precondition failure` 循环，CoreImage 生成图标），未定位。
- ⬜ **`NVMTL_GUC_LOW_LATENCY`**（`/Library/GPUBundles/NVMTLDriver.low-latency`）：默认关；上游记录 B580 上开它后 6 次运行 3 次 CAT error + GT reset（原因未明），本机暂不启用。
- ⬜ **`NVMTL_ASYNC_TEX_UPLOAD=1`**、**`NVMTL_CS_HAZARD=1`**、**`NVMTL_CONC_NO_BARRIER=1`**、**`NVMTL_BUFREUSE_ANYTIME=1`**：默认关的 opt-in，未在本机 A/B。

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

**2026-12-28 stage3 实机尝试 → 已回滚**：用 blackrion 0.1.8 MTL 完整 bundle 装 EFI + `/Library` 后重启，新栈能加载（IntelXe/IntelXeFB/NMXAccel/NMXAGDC 0.1.8），但亮度无法调（blackrion IntelXeFB 只有 DP AUX 背光，本机面板用 MTL PWM）、~6.6 fps（`surfvram=0`，iGPU 拒绝 VRAM IOSurface，surface 全走系统内存上传）、WindowServer 被看门狗杀（40 s 无响应）、Spotlight 在 `MPSLibrary::MPSKey_Compile` SIGABRT 4 次、`debug.intelxe.sensors` 读数异常。已用 `xe-mtl.sh rollback --apply` 回滚并重启验证回到 440 0.1.7 栈（详见 [`docs/mtl-kernel-0.1.8.md`](docs/mtl-kernel-0.1.8.md)）。blackrion 还缺：MTL PWM 背光（M3）、iGPU surfvram/system pool 路径（M2/M3）、MPS 管线编译修复与 SLPC 时钟（M4）。

- [x] **M3 部分：MTL PWM 背光移植**（2026-12-28）：把 440 合并版 `IntelXeFB` 的背光（`xebl` 头 + `IntelXeBacklightHandler` + `bl*` + `debug.intelxefb_bl/blinfo/bl_gamma`）移植进 blackrion `IntelXeFB`，补丁 [`patches/blackrion-mtl/IntelXeFB-mtl-pwm-backlight.patch`](patches/blackrion-mtl/IntelXeFB-mtl-pwm-backlight.patch)。`build.py --only IntelXeFB` 零警告，host 测试全过；未实机启动（等 surfvram 等其余 M2–M4 项）。
- [x] **iGPU surfvram / system pool**（M2/M3，~6 fps 根因，2026-12-28）：blackrion `mtl-uma-surfvram` 分支（commit `3704866`）实现系统内存 backing：`xeSurfAdopt` 在 iGPU 上 `allocSys` + `DmaMap`（WC，pinned，placement 1），`svCopyBo` 走 CPU 拷贝（linear），去掉 ioctl/capability 的 `isDgfx` 门、NMXAccel 的 `gNmxUMA` 门、插件的 `nvmtl_use_vram(g_integrated)` 门；`build.py --surfvram 2` 让 stage3 默认开 surfvram。补丁 [`patches/blackrion-mtl/IntelXe-iGPU-surfvram.patch`](patches/blackrion-mtl/IntelXe-iGPU-surfvram.patch)，bundle 在 `~/.capy/work/build-mtl-bl/bundle`，`xe-mtl.sh check` 通过，未实机启动。
- [ ] **MPS 管线编译失败**（用户态插件/翻译器，非 blackrion 特有）：Spotlight/mediaanalysisd `SIGABRT` in `Metal MTLReportFailure → MPSLibrary::MPSKey_Compile`（`Espresso::MPSEngine::mps_convolution_kernel::__launch`）；440 0.1.7 栈上 2026-12-28 20:12/20:19 同样出现。
- [ ] **SLPC 时钟/传感器**（M4）：`debug.intelxe.sensors` act 0 MHz / req 200 MHz。

### 2.2 IntelXeFB 0.1.8（合并版已安装并实机验证）

- [x] 试装 `dist/IntelXeFB-0.1.8.kext`（0.1.8 源码 + 440 补丁 + 还原的 `IntelXeCursorPlan.h`）：`sudo sh scripts/install-intelxefb-018.sh`，回滚 `sudo sh scripts/rollback-intelxefb-018.sh`。2026-12-28 12:50 重启后 `kmutil showloaded` 显示 `io.github.yusufklncc.IntelXeFB (0.1.8)` 已加载；2560x1600@120Hz 正常、背光 `mtl-pwm` 正常（sets 1 / restores 1 / errors 0）、PSR=2、DC=2、无 kernel 报错。
- [x] **VRR stamp 修复**：`debug.intelxefb_vrr_stamp=3`、`vrr_stamp_late=0`、`vrr_vbl=1`、`vrr_lfc=1` 已出现；`debug.intelxefb_pacing` 显示 `source: vblank interrupt, pipe A, period 8333206 ns (120.001 Hz), timestamps locked`。
- [x] **pacing**（`IntelXeFBPacing.h`、`intelxefb_pacing`）、**scaler late detach**（`intelxefb_scaler_late_detach=0` 默认）、**wa_skip**（`intelxefb_wa_skip=0` 默认）、**gpuscale**（`intelxefb_gpuscale=0` 默认，opt-in `nvram intelxefb-gpuscale=1`）。
- ➖ 不适用：`edidhpd`（热插拔 EDID 重读，eDP 内屏无热插拔）、第二 pipe（pipe B，单屏）、multi-head NMXAccel（`nmxheads=1`，单屏）、v0.1.9-test1 的 5120×2880 HiDPI backing（4K 面板才需要）。

### 2.3 用户态 opt-in 开关（2026-12-28 已在本机 A/B 实测）

写进 `/Library/GPUBundles/nvmtl/nvrm610.conf`（`scripts/nvmtl-conf.sh` 写入并备份原文件；单进程测试用环境变量 + `NVMTL_PROCESS_ENV=1`）。测试程序用上游 `user/tests/metal/*.m`、`user/tests/vulkan/*.c` 现场编译（`~/.capy/work/tests`）。

- [x] `INTELXEDEC_DIRECT=all`：**已启用**。4K HEVC 60 帧：libavcodec 64.3 fps / 5.72 ms CPU 每帧 → direct 82–94 fps / 2.0–2.3 ms，0 错误（原 conf 是 440 留下的 `INTELXEDEC_DIRECT=0`）。
- [x] `NVMTL_ICB_DGC=1`：**已启用**。`mtl_gpu_icb2` 12 PASS / 0 FAIL（不开时拒绝，exit 2）。
- [x] `NVMTL_SPARSE_TEXTURES=1` + `NVMTL_SPARSE_TIER2=1`：**已启用**。`mtl_sparse` 106/106、`mtl_sparse_buffer` 27/27、`mtl_sparse_tier2` 21/21。
- [x] `ANV_UFENCE=1`：**已启用**（`scripts/com.whynusn.anvufence.plist` LaunchAgent 登录时 `launchctl setenv ANV_UFENCE 1`）。`vkfence_lat` submit→wait p50 52.6 → 28.6 µs、p99 2963 → 339 µs；`vk_smoke`、`vksparse` 117/117 通过，user fence 0 fault。注意：ANV 直接读环境变量，`nvrm610.conf` 只接受 `NVMTL_*`/`NVK_*`/`NVRM_*`/`INTELXEDEC_DIRECT`/`INTELXEVENC_UPLOAD` 键，所以用 LaunchAgent。
- [x] `NVMTL_METAL4=1`：**暂不启用**。`mtl4_e2e all` 50 PASS / 2 FAIL（跨队列 event wait 超时、counter heap resolve 返回 0）；其余 Metal 4 用例（compute/blit/render/barriers/feedback/residency/frames/indirect/bindless/depth/suspend/accel）通过。
- [x] `NVMTL_FENCE_SPIN_US=100`：**不启用**。`mtl_lat` 无可测收益（p50 69.0 vs 68.9 µs，p90 反而 163 vs 139 µs）。
- [x] `NVMTL_SHARED_VRAM=1`：➖ iGPU 无 BAR1/VRAM window（`debug.intelxe.vram` window 0 MB，system BOs 3834 MB），不适用。
- [x] `NVMTL_IMPORT_UNALIGNED=1`：**不启用**（上游记录 6 次运行有 1 次 fault，风险高）。
- [x] `NVMTL_DB_KEEP=0`、`NVMTL_DB_BUFOFF=0`：保持默认（keep 开、bufoff 关，上游实测默认最优）。
- [x] `NVMTL_SCANOUT_READBACK=1`：保持默认 phase 4（截图回退开关，仅在出现旧帧时加）。
- [x] `NVMTL_YUV422=0`：保持默认开（摄像头 4:2:2 格式正常，无需关闭）。

### 2.4 其它

- ➖ 不适用：BAR window / `bar_revoke`（iGPU 无 BAR2/VRAM window）、ASPM（iGPU）、HDMI、`debug.intelxefb_vrr_window`（默认 0）、Level Zero / SYCL / IGC（compute 栈，未支持 MTL）、SSDT-ARCOFF 三级表（iGPU 不用）、Lunar Lake HybridPM。

### 2.5 WindowServer 采样与 surface 纹理缓存（2026-12-28 23:05）

`sample 202 2`（`~/.capy/work/ws-sample.txt`，主线程 1184 采样 / 455 忙 / 729 空闲）的 CPU 分布：QuartzCore 20.7%（`CA::Render::Updater::prepare_layer*`）、Mesa `libvulkan_intel` 19.1%（`vk_dynamic_graphics_state_copy`、`anv_cmd_buffer_bind_shaders`、`emit_pipe_control`、`cmd_buffer_flush_gfx_pointers`、`gfx125_CmdDrawIndexed`、`anv_AllocateDescriptorSets`）、SkyLight 10.5%、libobjc 10.3%、malloc 7.9%、kernel 6.2%、NVMTLDriver 5.9%、libsystem_platform 5.7%（memmove）、CoreFoundation 5.1%。即驱动栈（Mesa+NVMTLDriver）约占 WindowServer CPU 的 25%，其余 75% 是 Apple 自己的 CoreAnimation/SkyLight 合成逻辑。

**最大单项**：主线程墙钟约 24%（240/1184 采样）卡在 `nvmtl_surface_image_create → nvmtl_vk_surface_vram_anv → anv_AllocateMemory → anv_nvmtl_surface_vram_staged → nvmtl_surface_vram_ioctl → mach_msg2_trap`，另有 ~4% 在 `xe_vm_bind` ioctl。原因：WindowServer 每帧都重新 `newTextureWithDescriptor:iosurface:plane:` 包装同一批 IOSurface（日志里同一 surface 指针被包装 2 万多次），插件只对私有镜像（`!_vramOn`）做弱缓存，VRAM-backed（surfvram）纹理每次都重新走内核 adopt/import ioctl + `vkAllocateMemory` + 新 `VkImage`。`debug.intelxe.surfvram_stats` 同期 imports ~57/s、adopted ~20/s。

- [x] **插件：VRAM-backed surface 纹理强引用 LRU（16 条）**（commit `8e72bf5`，补丁 [`patches/blackrion-mtl/NVMTLDriver-surface-texture-cache.patch`](patches/blackrion-mtl/NVMTLDriver-surface-texture-cache.patch)）：同一 surface（指针相等）/plane/格式/`_ropt`/`_fbo`/`_usage`/无 swizzle 时直接返回缓存的 `NVMTLTexture`，不再 ioctl/建 image。已更新进 bundle 与 SSV 布局（preflight 0 failure），**等 `sudo ssv-install.sh --apply` + 重启验证**：看 WindowServer `nvmtl.log` 的 `reused (no import ioctl` 与 `debug.intelxe.surfvram_stats` 的 imports 速率。
- [ ] **WindowServer descriptor-buffer 模型**（`/tmp/nvmtl-desc-buffer-WindowServer`）：采样显示 `anv_AllocateDescriptorSets` 只占 0.7%，收益存疑，且重启 WindowServer 会结束 GUI 会话，暂不做。
- [ ] **Mesa/ANV 每 draw 状态发射**（`vk_dynamic_graphics_state_copy`、`anv_cmd_buffer_bind_shaders`、`emit_pipe_control` 合计 ~4% WindowServer CPU）：在 Mesa 补丁里，改动大，暂不做。
- [ ] **`NVMTL_ASYNC_TEX_UPLOAD=1` / `NVMTL_CS_HAZARD=1`**：仍需 A/B（改 `nvrm610.conf` 需 sudo），收益未知。

### 2.6 完成中断延迟（dispatchlat / presentcost，2026-12-29 00:00–00:35）

重启验证 surface 纹理缓存后（命中 8000+，`reused (no import ioctl`，imports 从 ~57/s 降到个位数，`surfvram_stats` imports 4499 / creates 252），帧率升到 ~47 fps 但 mark 仍 ~11.7 ms，用户主观感受仍是"不明显"。继续用两个上游自带但从未在本机开启的诊断把瓶颈定位到**完成中断延迟**：

- **逐 pass GPU 计时**（插件 passtime 诊断，`/tmp/nvmtl-passtime-request` 标记文件触发，结果 `nvmtl-passtime-<pid>.log`）：Capy GPU 进程每帧 GPU 工作约 **1.1 ms**（1728x1280 全帧 pass 1.0–1.1 ms，另有一批 64–512 px 小 pass 每个 ~25–30 µs）；WindowServer 每帧 5–13 个 pass 共 **0.95–1.4 ms**（全屏 2560x1600 合成 0.4–0.9 ms；缩放窗口 1898x1390 两个 pass 1–7.5 ms 只在窗口动画时出现）。即 GPU 实际工作量很小。
- **内核 jobtime**（`sudo sysctl -w debug.intelxe.jobtime=1 debug.intelxe.fw_hold=1`，`~/.capy/work/jobtime.txt`）：845 个 job 平均 **batch 1.9 ms**，但「batch 完成 → 中断被处理」平均 **10.6 ms**（最大 752 ms）、「中断 → 等待者被唤醒」0.6 ms。mark 等待的是 GPU 完成，所以 11.7 ms 的大头是**中断路径延迟**，不是 GPU 计算。
- WindowServer 主线程采样（`~/.capy/work/ws-sample2.txt`）吻合：8.5% 卡在 present 事务 ioctl（`IOPresentmentEnd → IOAccelDisplayPipeTransactionBegin → mach_msg2_trap`），4.5% 在新 surface 的 import ioctl（surface 缓存只覆盖已见过的 surface，新分配的仍走 ioctl——正常）。

**对策（上游 0.1.8 的 dispatchlat/presentcost，代码已在本机构建的 kext 里，默认全关）**：

| 开关 | 作用 | 状态 |
|---|---|---|
| NVRAM `intelxe-irqfilter=1` | 中断改用 filter source（primary 中断上下文） | ✅ 已写入 NVRAM（00:24），**重启生效** |
| `debug.intelxe.irq_wake=1` | 过滤程序里直接唤醒 fence 等待者，省掉 workloop 排队 | ✅ 已开（重启前无 filter 不生效；tune.sh 持久化） |
| `debug.intelxe.sync_spin_us=200` | syncobj 等待先自旋 200 µs（10 s 内 1730 次等待 149 次自旋命中，免睡） | ✅ 已开并持久化 |
| `debug.intelxefb_flip_first=1` | VBL 线程先完成在飞的 flip 再跑客户端（presentcost） | ✅ 已开（8 s A/B 无异常、late 0）并持久化 |

持久化：`/Library/Application Support/IntelXePower/tune.sh`（LaunchDaemon 每 120 s 重设，含重启后自动恢复；备份 `tune.sh.bak-0129`）。

- [x] **重启验证（2026-12-29 00:44）**：`irq source filter` 生效，`early wakes 289931/289975`（99.96% 的中断都在过滤程序里提前唤醒等待者）；`jobtime` 重测：`irq->waiter 609 µs → 21.4 µs`（快 28 倍）。`->irq handled` 仍显示 12.9 ms——那是 workloop 的处理时间戳，等待者已经不在那里等了，对延迟无关。实测 present：轻负载测试程序下 gap 17.6 ms（57/s）、mark 5.8 ms、flip 5.2 ms；Capy 重负载下 gap 20.6 ms（48.6/s）、mark 7.8 ms、total 12.3 ms。用户体感：Capy 内 UI 切换响应变快。
- [ ] **mark 剩余 ~3–4 ms 的构成**：合成 CB 的 GPU 工作 ~1.0–1.4 ms + fold + 排在它前面的应用帧（GUI 进程以 100+ fps 提交）。已做 **WSprio**（blackrion `2c5b737`，[`patches/blackrion-mtl/IntelXe-ws-prio.patch`](patches/blackrion-mtl/IntelXe-ws-prio.patch)）：WindowServer 的非媒体队列建队列时给 GuC HIGH 优先级（`debug.intelxe.ws_prio`，默认 1），让合成跳过应用帧的排队。EFI 的 IntelXe.kext 已换（见 2.6 末），**等下一次重启验证**：mark 预期 5.8 → ~2–3 ms。
- [x] **WSprio 重启验证（2026-12-29 02:00）**：EFI 的 IntelXe.kext 即 WSprio 版（哈希一致），队列优先级生效；轻负载测试 mark 5.83 → **4.47 ms**、total 11.07 → 9.04 ms（iconservicesagent 重建图标期间测的，仍有 CPU 竞争，干净环境会更低）。**遗留**：`debug.intelxe.ws_prio` 的 `sysctl_register_oid` 忘了加进 IntelXe.cpp 的手动注册表（功能默认开，只缺 A/B 开关），下次动内核时补。
- [x] **HP logo 卡死排查（2026-12-29 01:05）**：换 kext 后首次启动卡在 HP logo（verbose 都没出）。事后确认 EFI 里就是新 kext 且随后正常启动——卡死发生在内核启动前，kext 无法影响；结论是换 kext 后首启的偶发固件/OC 问题。对策：改 EFI 前先留 `.prev` 备份，卡 logo 先等 10 分钟再断电。
- [x] **iconservicesagent 100% CPU 循环根治（2026-12-29 02:07）**：根因是 `NVMTL_SPARSE_TEXTURES=1` 让翻译器拒绝 `sparse_color::resident()` 的 shader，图标重建每次开机循环 5–15 分钟（这次 15+ 分钟、18 次拒绝、杀进程才停）。已从 `/Library/GPUBundles/nvmtl/nvrm610.conf` 移除两个 SPARSE 行（备份 `~/.capy/work/nvrm610.conf.bak-sparse`，配置里留了注释），重启 agent 后重建 1.5 分钟正常结束、0 拒绝。稀疏纹理在本机的实际收益未知，代价明确——除非专门 A/B，否则不再开。
- [ ] ~~若 WSprio 生效后 flip（等 vblank ~4.5–5 ms）成为新短板~~ → **已做：presentcost2**（blackrion `6f04239` + `411a993`，NMXAccel，/Library/Extensions 不碰 EFI）：
  - `debug.nmxaccel_txn_early=1`：事务在 flip 排队（arm）时就完成，不等上屏——等 vblank 的 4.9 ms 移出关键路径，WindowServer 可以边等边编下一帧。迟到的完成按过期处理（只补测 flip 阶段耗时）。风险：合成 surface 复用时的撕裂（社区 WTL#31 在"等更久"方向见过残影），带运行时开关可随时关；
  - `debug.nmxaccel_async_no_wait=1`：上一帧还在飞时，提交不再占住 WindowServer 最多 1.25 个刷新周期（nmxIopAsyncStart 的等待循环——**这才是每帧串行的真正源头**，采样里 WS 主线程卡在事务 ioctl 就是它），改为立即排队，让下一帧的编码与 present 重叠。两项叠加，理论帧周期 → max(编码时间, vblank 节拍)。
- [x] **社区调研（2026-12-29 03:45）**：CASyncFix（Lilu 插件，修 QuartzCore finish_every=128 的周期性 waitUntilCompleted + SkyLight 玻璃窗口强制展平）——装上后在本机**负优化**（WS CPU 45→166%，mark 5→14 ms，描述符回收速率×45：取消背压后 WindowServer 空转），已在 config 禁用（文件保留，`-casyncoff` 同效）；同款 125H 社区参考：bayernliga123（90Hz 67.9% 准时帧）、samwu07（wsmark → 拖动 58-60 fps）；零拷贝 flip 是 XeGfx 系已验证的远期方向；HP EC PL4 守护我们已有（hpm-mch 版 HybridPM，MSR 0x601 floor 109W，fixes=0 健康）。
- [x] **dirty-mark 批量化评估（原计划第 3 项）**：实测 mark 路径每帧 ~1.4 次 ioctl（上游 #566 已按 surface+plane 去重），批量化要改 Mesa→IntelXe.kext 三层（EFI 风险），收益 +1–2 fps——**不做**，性价比不成立。
- [ ] stage3f 后待验证：CASyncFix 禁用生效（WS ~45%）、txn_early + async_no_wait 的拖动 A/B（15 秒拖动 + 撕裂检查）。
- [ ] 若 mark 下降到位后 flip（等 vblank ~4.6 ms）成为新短板：评估 440 闭源栈的直提交/直翻转路径移植（见 3.3）。
- [ ] passtime 诊断流程写进 [`docs/performance.md`](docs/performance.md) 第 8 节（已写）。

## 3. 建议顺序

1. ~~试装合并版 `IntelXeFB-0.1.8.kext`~~ ✅ 已装并验证（2026-12-28 重启后）。
2. ~~用户态 opt-in 开关 A/B~~ ✅ 已测（见 2.3）：`INTELXEDEC_DIRECT`、`NVMTL_ICB_DGC`、`NVMTL_SPARSE_*`、`ANV_UFENCE` 已启用；`NVMTL_METAL4` 暂不启用。
3. 内核态：把 440 0.1.7 的 MTL 支持移植进上游 0.1.8 源码（最大收益：CAT 修复 + display boost 分步提频 + wa audit）。参考 `blackrion/intelxe-mtl`（0.1.8 + MTL bring-up，M1a/M1b 已实现，M2–M4 仍是设计稿）；本机已用 MacKernelSDK + 固定固件编译出 0.1.8 MTL `IntelXe.kext`（`~/.capy/work/build-mtl`），host 测试通过，但缺 440 的显示/媒体补丁，暂不装 EFI。详见 [`docs/mtl-kernel-0.1.8.md`](docs/mtl-kernel-0.1.8.md)。
