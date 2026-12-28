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
