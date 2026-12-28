# blackrion/intelxe-mtl 补丁（0.1.8 + MTL bring-up）

针对 `blackrion/intelxe-mtl`（分支 `mtl-bringup`，commit `7dcc9ed`）的本机补丁，目标设备 8086:7D55。

## IntelXeFB-mtl-pwm-backlight.patch

把 440 合并版 `IntelXeFB` 的背光实现移植进 blackrion 的 `IntelXeFB`（M3 的一部分）。

**背景**：2026-12-28 stage3 实机启动 blackrion 0.1.8 MTL 栈时亮度无法调——blackrion 的 `IntelXeFB` 只实现了 DP AUX 0x340/0x700 背光，而本机 MTL 面板用 MTL PWM（`BXT_BLC_PWM_CTL` 0xC8250/0xC8350）。

**内容**：

- `IntelXeBacklight.h`：换成 440 的 `xebl` 版本（`ProbeInput`/`Plan`/`computePlan`，`kModeMtlPwm` + `kModeIntelHdrNits` + `kModeVesaAux`，gamma 2.2 曲线，`parseDisplayIdLuminance`）。
- `IntelXeFB.cpp`：
  - `IntelXeBacklightHandler`（`IODisplayParameterHandler`）：发布 `brightness` / `linear-brightness` / `usable-linear-brightness`，`setDisplay` 绑定、`doIntegerSet` 写硬件并刷新 `IODisplayParameters`。
  - `blInit`（探测 DP AUX 0x340/0x700 + PWM 0xC8250/0xC8350，`computePlan`）、`blWriteHwLocked`（PWM 写 `PWM_DUTY`，AUX 写 DPCD）、`blAttachHandler`/`blDetachHandler`、`blRestoreLocked`、`blSetUiLevel`/`blSetLinearLevel`、`blInfo`。
  - `blank()` 关背光/唤醒恢复、`resumeDisplay` 恢复、`start` 里 `blInit()` + `blAttachHandler()`、`programMode` 里 `blAttachHandler()`、`stop` 里 `blDetachHandler()`。
  - sysctl：`debug.intelxefb_bl`（读写 UI 亮度 0..1024）、`debug.intelxefb_blinfo`、`debug.intelxefb_bl_gamma`。
- `tests/mtl_display_test.cpp`：`panel()` 改为测 `xebl`（MTL PWM 正/反极性、VESA 16-bit、Intel HDR nits、DisplayID 亮度解析、`f16ToU16`）。

**适配说明**：

- blackrion 的 `fIsIgfx`/`fIsMtl` 用 `fUma`（这个 fork 只匹配 7D55）。
- 440 的 `dpcd()` 在 blackrion 里对 iGPU 返回 -1（AUX 由 `panelTransfer` 管），所以新增 `blDpcd()`：按需置 `AUX_POWER_REQUEST` 后调 `dpcdAt(fAux, ...)`，再恢复。
- `blNoteDisplayBound()` 去掉了 440 的 `dmSyncSchedule(25000)`（blackrion 没有 DMC 同步线程）。
- 440 的 `if (fIsLnl) IOSleep(18)` 只针对 LNL，未搬。

**应用**：

```sh
cd ~/.capy/work/blackrion
git checkout -b mtl-pwm-backlight
git am /path/to/patches/blackrion-mtl/IntelXeFB-mtl-pwm-backlight.patch
```

**构建与测试（本机已验证）**：

```sh
cd ~/.capy/work/blackrion/kernel/IntelXe
python3 build.py --sdk ~/.capy/work/build018/external/MacKernelSDK \
    --firmware ~/.capy/work/mtl-fw --output ~/.capy/work/build-mtl-bl --only IntelXeFB
# -> ~/.capy/work/build-mtl-bl/IntelXeFB.kext（420496 字节，零警告）

cd ../IntelXeFB/tests
c++ -std=c++17 -I.. -o /tmp/mtl_display_test mtl_display_test.cpp && /tmp/mtl_display_test
# MTL display checks passed
# 其余：pacing_test 43、scale_test 38、vrrvbl_test 138、vrrwindow_test 400057、
#       edidhpd_test 131（+ ../IntelXeEdid.cpp）、plan_test 285（+ ../IntelXeEdid.cpp）全部通过
```

**状态**：已编译、host 测试通过，**未实机启动**——blackrion 栈还缺 iGPU surfvram（~6 fps 的根因）、MPS 管线编译修复、SLPC 时钟，单修背光还不能日常用。

## IntelXe-iGPU-surfvram.patch

给 blackrion 的 surfvram 加 iGPU（系统内存）backing，对应 440 0.1.7 fork 的 `sys_pool`/`sys_flat_ccs` 路径（M2/M3）。

**背景**：stage3 时 `debug.intelxe.surfvram=0`，每个窗口 surface 都走系统内存上传（WindowServer 日志 `surface upload (imported pages, implicit sync)=8958` / 20480 次提交），只有 ~6.6 fps。440 0.1.7 在本机 surfvram=2 是开着的，backing 在系统内存（`surfvram: surface %u plane %u -> %llu KB of sysmem`）。

**内容**（commit `3704866`，基于 `mtl-pwm-backlight`）：

- `kernel/IntelXe/IntelXe.cpp`：MTL 7D55 不再强制 `gSurfVram = 0`。
- `kernel/IntelXe/xe_core.cpp`：
  - `xeSurfAdopt`：iGPU 上分配 pinned 系统内存 BO（`allocSys` + `DmaMap`，WC，`placement=1`），跳过 `vramAllocBo`/`vramClear`/`gClearOk`；失败路径释放 `bo->sys` 并回退 `gSysUsed`。
  - `svCopyBo`：iGPU 上 backing 与 surface pages 都在系统内存，等 surface fence 后用 CPU 拷贝（`md->writeBytes`/`md->readBytes`，WC 先 `flushRange`）；只支持 linear（Tile4 返回 `EOPNOTSUPP`）。
  - 去掉 `SURFACE_VRAM`/`SURFACE_DIRTY` ioctl 与 `INTELXE_CAP_SURFACE_VRAM`/`_LAYOUT` 的 `isDgfx` 门。
- `nullmoth/kexts/NVRM/accel/nvrm-accel.cpp`：去掉 `nmxSurfVram`/`nmxSVAdoptPending` 的 `gNmxUMA` 门。
- `nullmoth/plugin/nvmtl_vk.c`：`nvmtl_vk_anv_vram`/`nvmtl_vk_surface_share_on` 不再要求 `!integrated`（由内核 capability 决定）。

**构建（本机已验证）**：

```sh
cd ~/.capy/work/blackrion/kernel/IntelXe
python3 build.py --sdk ~/.capy/work/build018/external/MacKernelSDK \
    --firmware ~/.capy/work/mtl-fw --output ~/.capy/work/build-mtl-bl --only IntelXe --surfvram 2
# --surfvram 2 把 IntelXeSurfVramDefault=2 写进 personality（stage3 的 boot-args 没有 intelxe_surfvram=2）

cd ~/.capy/work/blackrion/nullmoth/build
OUT=~/.capy/work/build-mtl-bl MACKERNELSDK=~/.capy/work/build018/external/MacKernelSDK bash build-intelxe.sh kexts

cd ~/.capy/work/blackrion/nullmoth
xcrun --sdk "$(xcrun --show-sdk-path)" clang -isysroot "$(xcrun --show-sdk-path)" -arch x86_64 -mmacosx-version-min=15.0 \
    -bundle -fobjc-arc -O1 -Wno-protocol -Wno-incomplete-implementation -Werror=unguarded-availability-new \
    -I$HOME/.capy/work/tests/vulkan_inc -o ~/.capy/work/build-mtl-bl/NVMTLDriver plugin/NVMTLDevice.m \
    -framework Foundation -framework Metal -framework IOSurface -framework IOKit -framework CoreFoundation
```

bundle 组装：`~/.capy/work/build-mtl-bl/bundle`（基于上次 bundle，替换 `kexts/{IntelXe,IntelXeFB,NMXAccel,NMXAGDC}.kext` 与 `GPUBundles/NVMTLDriver.bundle/Contents/MacOS/NVMTLDriver`，`codesign -f -s -` 后重算 `SHA256SUMS.txt`）。`XE_MTL_BUNDLE_DIR=~/.capy/work/build-mtl-bl/bundle bash tools/mtl/xe-mtl.sh check` 通过；IntelXe host 测试 `platform_test` 1877、`probe_mtl_test` 27、`probe_css_test` 24、`mtl_m1a_test` 通过。

**状态**：已编译、bundle check 通过，**未实机启动**。

**附注**：stage3 时看到的 Spotlight/mediaanalysisd `MPSLibrary::MPSKey_Compile → MTLReportFailure` SIGABRT 在 440 0.1.7 栈上同样出现（2026-12-28 20:12 Spotlight、20:19 mediaanalysisd），不是 blackrion 内核特有，属于 0.1.8 用户态插件/翻译器的独立问题。

## IntelXeFB-NMXAccel-mtl-smooth.patch

流畅度修复与诊断（commit `c25b647`，基于 `mtl-uma-surfvram`）。

**背景**：2026-12-28 21:09 重启后新栈（blackrion 0.1.8 MTL）能日常使用，但展开控制中心/拖动窗口时出现「上下左右瞬间频繁移动」的撕裂/跳动，约 10 分钟后随热缓存消失。定位到两处：

- **NMXAccel 的 surface wait 是 100 ms**：blackrion 源码 `kSurfGpuWaitMs = 100`，而官方 0.1.8 release 二进制里是 800 ms（`otool` 反汇编：旧栈 `movl $0x320` = 800，新栈 `movl $0x64` = 100）。冷缓存编译着色器时一帧 100–800 ms，100 ms 超时后 present 把还在被 GPU 写的 scan-out buffer 翻上屏 → 撕裂/窗口跳动。实测新栈 `debug.nmxaccel_mark_timeouts=347`（旧栈 8 次），`mark_wait_max_us=101126`。
- **IntelXeFB 光标平面缺 SAGV/transition 水位**：UMA 上光标 plane 的 `CUR_WM_SAGV`/`CUR_WM_SAGV_TRANS`/`CUR_WM_TRANS` 与 `CUR_WM1..5` 未写，且缩 plane 1 的 DDB 时没有检查 plane 1 的水位块数是否放得下。

**内容**：

- `nullmoth/kexts/NVRM/accel/nvrm-accel.cpp`：`kSurfGpuWaitMs` 改为 `static int gSurfGpuWaitMs = 800;` + `surfGpuWaitMs()` clamp [10, 2000]，新增 sysctl `debug.nmxaccel_surf_wait_ms`（RW，默认 800）并注册；日志/注释/计数器描述同步更新。
- `kernel/IntelXeFB/IntelXeFB.cpp`：新增 `CUR_WM_SAGV`/`CUR_WM_SAGV_TRANS`/`CUR_WM_TRANS`/`PLANE_WM1`/`PLANE_WM1_SAGV` 常量；`cursorInit` 用 `intelxeuma::cursorDdbPlan(buf, cur, kCurDdbBlocks, rd(PLANE_WM1(p,0)), rd(PLANE_WM1_SAGV(p)), ...)`；`cursorWriteLocked` 在 UMA 上补 `CUR_WM(p,1..5)=0`、`CUR_WM_SAGV=CUR_WM_EN|8<<14|24`、`CUR_WM_SAGV_TRANS=0`、`CUR_WM_TRANS=0`；stop 路径清 `CUR_WM_SAGV`；`setCursorImage` 用 `intelxeuma::clampCursorDim`；`pmInfo` 增加 CUR_WM1-5/CUR_WM_SAGV/CUR_WM_SAGV_TRANS/CUR_WM_TRANS/PLANE_BUF_CFG1/PLANE_WM1_0/PLANE_WM1_SAGV/PLANE_SURF/PLANE_SURFLIVE/PLANE_CTL/PLANE_STRIDE/FRMCOUNT/underruns，buffer 2048→4096；`intelxefb_peek/pminfo/blinfo/edidinfo/hpdinfo/vrrinfo` 去掉 `rootOnly()` 改为非 root 可读（poke/bl/mode/dpcd/link/vrr/pm/hpd/irq 仍 root-only）。
- `kernel/IntelXeFB/IntelXeUma.h`：新增 `cursorDdbPlan(planeBuf, curBuf, curBlocks, wm0, wmSagv, newPlaneBuf, curDdbStart)`（缩 plane 1 DDB 前检查 `wmBlocks <= end - curBlocks + 1`），`cursorDdbSplit` 改为调用 `cursorDdbPlan(...,0,0,...)`；新增 `clampCursorDim(d)`。
- `kernel/IntelXeFB/tests/mtl_display_test.cpp`：新增 cursorDdbPlan 水位断言。

**构建与测试（本机已验证）**：

```sh
cd ~/.capy/work/blackrion/kernel/IntelXe
python3 build.py --sdk ~/.capy/work/build018/external/MacKernelSDK \
    --firmware ~/.capy/work/mtl-fw --output ~/.capy/work/build-mtl-bl --only IntelXeFB
cd ../IntelXeFB/tests
c++ -std=c++17 -I.. -o /tmp/mtl_display_test mtl_display_test.cpp && /tmp/mtl_display_test
# 其余：pacing_test、scale_test、vrrvbl_test、vrrwindow_test、edidhpd_test、plan_test 全部通过

cd ~/.capy/work/blackrion/nullmoth/build
OUT=~/.capy/work/build-mtl-bl MACKERNELSDK=~/.capy/work/build018/external/MacKernelSDK bash build-intelxe.sh kexts
```

**状态**：已装进 bundle 并 stage3 安装（2026-12-28 21:48），等重启验证。

## 2026-12-28 22:00 追加：display boost 自己的上限（`disp_boost_max_mhz`）

cool 档 `slpc_max=1200` 时，0.1.8 的 adaptive display boost 被 `xeBoostClamp` 钳在 slpc_max，只能到 1200 MHz；实测 `debug.intelxe.disp_boost_stats` 显示 `steps 1000/1100/1200`、`ineffective 31`、`held 20630`——boost 试了但清不掉错帧，随后进入 hold-off。上游 0.1.8 的 blur boost（90 → 173–177 fps）需要能升到 RP0。

- `kernel/IntelXe/xe_slpcboost.h`：`XeSlpcBounds` 增加 `userBoostMax`；新增 `xeDispCeiling(b)`（`disp_boost_max_mhz` 或 slpc_max，clamp 到 [RPn, RP0]）与 `xeDispClamp`；`xeDispFloor`/`xeDispAdaptFloor` 改用 `xeDispClamp`（`slpc_boost` 的 10 s lease 仍用 `xeBoostClamp`，不越过 slpc_max）。
- `kernel/IntelXe/xe_core.cpp`：`gDispBoostMaxMhz` + `slpcBounds()` 传入；`dispAdaptCfg` 的 top/step0/step1 用 `xeDispClamp`；`xeDispBoostStats`/`dispAdaptStats` 用 `xeDispClamp` 报告。
- `kernel/IntelXe/IntelXe.cpp` / `IntelXe.h`：sysctl `debug.intelxe.disp_boost_max_mhz`（0 = slpc_max，默认；写时 `xeDispBoostKnob()` 立即重算）。
- `tests/dispboost_test.cpp`：新增 5 条断言（display boost 可越过 slpc_max 到自己的上限、slpc_boost 仍被 slpc_max 钳住、disp_boost_mhz 在上限内、上限钳 top、lease 结束回到 slpc_min）。`dispboost_test` 222 checks 0 failed、`slpcboost_test` 128 checks 0 failed。
- `scripts/tune.sh`：cool 档 `disp_boost_max_mhz=2200`（RP0），balanced/performance `0`（= slpc_max=2200）。

**状态**：IntelXe.kext 已重编（`build.py --only IntelXe --surfvram 2`）并更新进 bundle，`xe-mtl.sh check` 通过，等 stage3 安装 + 重启验证（`debug.intelxe.disp_boost_stats` 的 `steps` 应出现 1500/1850/2200 或 1700/1950/2200，`a_floor_mhz` 可到 2200，`debug.intelxe.sensors` 在 boost 时 act 2200）。

## NVMTLDriver-surface-texture-cache.patch（commit `8e72bf5`）

**背景**：2026-12-28 23:05 对 WindowServer 的 `sample`（`~/.capy/work/ws-sample.txt`，主线程 1184 采样中 455 忙）显示：`nvmtl_surface_image_create` → `nvmtl_vk_surface_vram_anv` → `anv_AllocateMemory` → `anv_nvmtl_surface_vram_staged` → `nvmtl_surface_vram_ioctl` 占主线程墙钟约 24%（240/1184 采样卡在 ioctl 的 `mach_msg2_trap`），另有约 4% 在 `xe_vm_bind` ioctl。原因：WindowServer 每帧都重新 `newTextureWithDescriptor:iosurface:plane:` 包装同一批 IOSurface（日志里同一个 surface 指针被包装 2 万多次），而插件只对**私有镜像**（`!_vramOn`）做弱缓存；VRAM-backed（surfvram）纹理每次都要重新走内核 adopt/import ioctl + `vkAllocateMemory` + 新 `VkImage`。`debug.intelxe.surfvram_stats` 同期 imports ~57/s、adopted ~20/s。

**内容**（`nullmoth/plugin/NVMTLDevice.m`）：

- `newTextureWithDescriptor:iosurface:plane:` 为每个 device 维护一个强引用 LRU（`NSMutableArray`，上限 16 条），与原有弱缓存并列。
- `nvmtlNewSurfaceTexture:...`：命中条件为 `_vramOn`、`_surf == surf`（指针相等；纹理持有 surface 引用，地址不会被复用）、plane/格式/`_ropt`/`_fbo`/`_usage` 相同且无 swizzle；命中时把纹理移到 LRU 尾部并直接返回同一个 `NVMTLTexture`（不再 ioctl、不再建 image）。新建的 VRAM-backed 纹理加入 LRU，超出 16 条淘汰最旧（同时释放其 surface 引用）。
- 命中时打日志 `surface texture: surface N WxH reused (no import ioctl; K hits)`（前 4 次及每 2000 次）。

**构建**（与之前相同的手工 clang，`-DNVMTL_DESC_DEFAULT_BUFFER=1`，不加 RELEASE）：

```sh
cd ~/.capy/work/blackrion/nullmoth && SDK="$(xcrun --show-sdk-path)" && \
xcrun --sdk "$SDK" clang -isysroot "$SDK" -arch x86_64 -mmacosx-version-min=15.0 -bundle -fobjc-arc -O1 \
  -DNVMTL_DESC_DEFAULT_BUFFER=1 -Wno-protocol -Wno-incomplete-implementation -Werror=unguarded-availability-new \
  -I$HOME/.capy/work/tests/vulkan_inc -o ~/.capy/work/build-mtl-bl/NVMTLDriver \
  plugin/NVMTLDevice.m -framework Foundation -framework Metal -framework IOSurface -framework IOKit -framework CoreFoundation
```

**状态**：已更新进 `~/.capy/work/build-mtl-bl/bundle` 与 `~/.capy/work/ssv-mtl/system-layout`（重新 ad-hoc 签名、重算 SHA256SUMS，`ssv-install.sh --preflight` 0 failure），等 `sudo ssv-install.sh --apply` + 重启验证（重启后看 WindowServer 的 `nvmtl.log` 是否出现 `reused (no import ioctl`，以及 `debug.intelxe.surfvram_stats` 的 imports 速率是否从 ~57/s 掉到个位数）。
