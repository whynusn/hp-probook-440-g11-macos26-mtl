# TODO：上游优化在本机的适配清单

对照上游 `intel-gpu-macos-driver` 0.1.8（`docs/ROADMAP.md`、`release/notes-0.1.8.md`、`git diff v0.1.7..v0.1.8`）和本机当前驱动栈的**纯核对表**。适配过程的叙述、数字与判决见 [`docs/journey.md`](docs/journey.md)；坑与撤销原因见 [`docs/pitfalls.md`](docs/pitfalls.md)。

图例：✅ 已生效 · 🟡 部分生效 · ⬜ 待适配/待验证 · ➖ 不适用

## 当前驱动栈

日常系统自 2026-12-28 21:09 起为 **blackrion 0.1.8 MTL 栈**（bundle `~/.capy/work/build-mtl-bl/bundle`，`xe-mtl.sh stage3`）；440 0.1.7 栈保留为回滚目标（`xe-mtl.sh rollback --apply`）。组件明细见 [`docs/status.md`](docs/status.md)。

## 0.1.8 内核态（blackrion `mtl-smooth` + 本仓库补丁）

- ✅ 0.1.8 内核全部修复/新增（wa audit、l2flush、waitlat、catdiag、irq、rc6、vrr timing、sensors 等，`debug.intelxe.build: rc018d`）。
- ✅ iGPU surfvram / system pool（M2/M3）+ **SysPool 复用**（`sys_pool_zero=0`，大分配 -69%）。
- ✅ MTL PWM 背光（M3）+ IntelXeFB 光标 SAGV/transition 水位 + DDB 水位检查。
- ✅ display boost 分步提频 + 本机追加 `disp_boost_max_mhz`（cool 档 boost 上限 RP0，SLPC 持续上限仍 1200）。
- ✅ **本机追加 WsLowLat**：WS 非媒体队列强制 GuC low-latency hint（mark 9.4-11.5 → 5.8-7.8 ms）。
- ✅ **本机追加 WSprio**：WS 队列 GuC HIGH 优先级（wsprio=0 的 A/B 已判决无收益，撤销）。
- ➖ `gpgpu_preempt` CAT 修复：MTL 无 Xe2 的 `FFSC_PERCTX_PREEMPT_CTRL`，内核强制 0。
- ⬜ `MEMORY_CAT_ERROR` 在 WsLowLat 开启后的长期观察（上游曾因它把系统 UI 排除出 hint）。

## 0.1.8 用户态（0.1.8 插件 + 本机构建）

- ✅ descriptor-buffer 模型默认（`-DNVMTL_DESC_DEFAULT_BUFFER=1`；不加 RELEASE 保留 `ANV_UFENCE=1` 与诊断）。
- ✅ 官方 0.1.8 translator 字节一致（`c3aaddbd…`，**不重签**）→ 163 条 spvcache 复用。
- ✅ nullmoth 3.0/3.1、PR #16 framebuffer-fetch overlap 5–15×、PR #16 每个被读 surface 都等 app 画完、Safari 硬解、摄像头 4:2:2、Chromium 157+ GPU sandbox、Zink/Vulkan。
- ✅ 沙盒 WebKit GPU 进程（插件进系统卷 SSV 快照，`/Library` 副本改名）。
- ✅ **本机追加 NVMTLDriver**：表面纹理强引用 LRU（WS 主线程 24% ioctl → 个位数 imports）、event 队列折叠（同队列跨 cb）、**p5 别名渲染**（合成直渲 scan-out，部署待重启 A/B）。
- ✅ opt-in：`INTELXEDEC_DIRECT=all`、`NVMTL_ICB_DGC=1`、`ANV_UFENCE=1`、`NVMTL_HITCH_MS=1`（测量）、`NVMTL_P5=1`（p5 门控，等重启）。
- ⬜ `NVMTL_METAL4=1`（2 FAIL：跨队列 event wait、counter heap resolve，观望）。
- ➖ `NVMTL_SPARSE_TEXTURES/TIER2`（判决不再开：翻译器拒绝 resident() shader → 图标重建 5–15 分钟 CPU 循环）。
- ⬜ `NVMTL_ASYNC_TEX_UPLOAD=1`、`NVMTL_CS_HAZARD=1`、`NVMTL_CONC_NO_BARRIER=1`、`NVMTL_BUFREUSE_ANYTIME=1`：默认关的 opt-in，未 A/B。
- ⬜ `NVMTL_GUC_LOW_LATENCY` 用户态路由：已被内核侧 WsLowLat 取代（`launchctl setenv` 到不了 WS）。
- ⬜ `NVMTL_ASYNC_NO_WAIT=1`（presentcost2 的 async 路径）：staged，A/B 待做；同批的 `txn_early=1` 实测挂死 WS，保持 0。

## 0.1.7 内核态（已有，继续用）

- ✅ direct submission（0.1.5 默认）、surfvram=2、0.1.5 的 TLB/绑定修复。
- ✅ HybridPM：MTL 支持 + MCHBAR PL 守护（本仓库补丁）。

## 本机特有修复（上游没有的）

- ✅ HybridPM MCHBAR 守护（HP EC 写 17/35 W）。
- ✅ 0.1.8 NMXAccel 的 MTL/LNL personality（官方缺失）。
- ✅ IntelXeFB 0.1.8 + 440 补丁合并版（含从二进制还原的 `IntelXeCursorPlan.h`；后成 blackrion 栈的一部分）。
- ✅ `debug.intelxe.disp_boost_max_mhz`、`debug.nmxaccel_surf_wait_ms`、`debug.intelxe.ws_prio/ws_lowlat` sysctl 注册修复。
- ✅ 电源三档 + IntelXePower App（Control Center 控件）。

## 遗留问题（未修）

- ⬜ MPS 管线编译 SIGABRT（Spotlight/mediaanalysisd，0.1.8 插件/翻译器独立问题）。
- ⬜ 翻译器状态发射优化（`vk_dynamic_graphics_state_copy` 等合计 ~4% WS CPU，Mesa 侧改动大，暂缓）。
- ⬜ p5 重启后的 A/B 与稳态复测（见 `docs/status.md` 的清单）。

## 不适用（本机）

BAR window / bar_revoke（无 BAR2）、ASPM（iGPU）、HDMI、`edidhpd`（eDP 无热插拔）、第二 pipe、multi-head、Level Zero/IGC（MTL 未支持）、SSDT-ARCOFF、Lunar Lake HybridPM、5120×2880 HiDPI backing、`NVMTL_SHARED_VRAM`（iGPU 无 BAR1）、`NVMTL_IMPORT_UNALIGNED`（fault 风险）。
