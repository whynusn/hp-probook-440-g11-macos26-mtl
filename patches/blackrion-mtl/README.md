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

## IntelXe-wslowlat.patch（commit `30a6c34`，2026-12-30 凌晨部署生效）

流畅度主攻第一刀：WindowServer 的非媒体队列强制 GuC 低延迟 hint。

**背景**：2026-12-29 深夜的诊断链（jobtime 逐作业计时，2113 个作业）测得 GPU 完成中断延迟：exec→guc 14.2µs、guc→ring 253µs、batch 执行 1.4ms（健康）、批结束→中断送达 **17.2ms（均值，峰值 2.4s）**——正常应 50-200µs。根因：NVMTL 插件有意把系统 UI 排除在 GuC low-latency hint 之外（`nvmtl_guc_hint_env()` 的 `else if (system_ui) { on = 0; why = "the system's interface" }`，2026-11-09 因 GuC MEMORY_CAT_ERROR/GT 复位 3/6 次而加）；`launchctl setenv NVMTL_GUC_LOW_LATENCY=1` 没有到达 WindowServer（LaunchDaemon 已装但无效），hint 无法从用户态补上。

**内容**：

- `kernel/IntelXe/xe_core.cpp`：exec-queue create ioctl 分支（WSprio 先例旁）加 WsLowLat force——WindowServer 的非媒体队列 `props.lowLatency = 1`（不清零插件已设置的）。`gWsLowLat` 默认 1。
- `kernel/IntelXe/IntelXe.cpp`：sysctl `debug.intelxe.ws_lowlat` 注册 + `start()` 里读开关：`-intelxe_nowslowlat`（关，优先级最高）> 开机参数 `intelxe_wslowlat=0/1` > NVRAM `intelxe-wslowlat=0/1`（后读者赢）。
- **顺带修复**：`debug.intelxe.ws_prio` 和 `ws_lowlat` 的 SYSCTL_INT 一直只定义、从未进 `sysctl_register_oid()` 列表——本库不用 section 注册，每个 oid 要手写注册行。所以上一版 boot 里 ws_prio 的旋钮根本不存在（功能靠默认值 1 硬生效）。
- 诊断位：`jobtime_stats` 尾部新增 ->irq handled 直方图（<100µs/<300µs/<1k/<3k/<10k/<33k/rest 七桶）+ force 队列计数（render/copy/compute 分类、media 保留计数，since boot）。

**部署**：驱动核心不在 aux KC（/Library/Extensions 只有 IntelXeFB/NMXAccel/NMXAGDC），是 OC 从 ESP 的 `EFI/OC/Kexts/IntelXe.kext` 注入的（kextstat 的 UUID 证实）。换装脚本 `~/.capy/work/wslowlat-deploy.sh`（自提权，备份→替换→MD5/UUID 校验→弹出）。ESP 挂载点：非 root 被 storagekitd 拒（"uid 501 skipping EFI partition owned by uid 0"），脚本内 `exec sudo bash "$0"`；OC 路径在 `/Volumes/NO NAME/EFI/OC/`（不在卷根）。

**实测（2026-12-30 03:00-03:45 boot，120Hz 面板）**：

- mark（WS 等帧，NMXAccel present 阶段）：**9.4-11.5ms → 5.8-7.8ms**（约降 35-40%），flip 4.3ms，present 全程 ~12ms。
- ->irq handled：均值 17.2ms → 10.2ms，但直方图呈双峰：65-75% <100µs（健康），4-8% ≥33ms。
- RC6=0 把 ≥33ms 桶从 8% 砍到 4%（RC6 进出与中断的竞态贡献一半尾巴）。
- force 计数 render 1/copy 0/compute 0：本版 boot 里 launchctl setenv 的 env 这次到了 WS（插件先把 hint 送进内核），force 只兜底 1 个队列。

**判决后的排除项（都值得记）**：

- 中断不丢：waiter 侧 fallback 唤醒 30895 次里只有 40 次是真丢中断（0.1%），raced 438——等待方健康。
- ->irq 直方图的大尾巴大部分是 jtCollect 的"最后一次中断归属"测量伪影（gJtIrqTs 是全局单戳，稀疏作业的完成常被下一个无关中断/下一次 vblank 记账），不是真实等待。
- direct submission（邮箱轮询快路，74k 次）对稀疏提交无效（`direct_idle_us` 提到 10ms 后 mtlat2 稀疏 p99 仍 2.65ms）：它省的是提交侧，而 app 的完成侧本来就不慢；且 `dsSystemUi()` 也把系统 UI 排除在外。
- 唤醒量化不是成分：`sync_spin_us` 200→2000µs，mark 无变化（7.2→7.8ms，噪声内）。
- RC6 与 mark 无关：rc6=0 时 mark 7.2ms（反而略高）。

**剩余瓶颈结构（下一轮主攻）**：present 全程 ~12ms > 120Hz 帧预算 8.3ms，所以帧节奏上不去：

1. **mark 7-8ms 的构成**：WS 的 composite 提交是异步的（`nvmtlSubmitAhead 32536/32768`），mark 的等待在 NMXAccel 的 swap 里（`nvSurfWaitReadyDue` 睡在 gSurfPendLock，由插件的 ready mark 唤醒）。frame 的 GPU 工作链（jobtime batch 2-2.6ms，max 40ms）+ 提交/唤醒开销。mark 平均比单 job 往返（~3ms）多 ~4ms——疑似多 part 链或 ready-mark 传播链的额外跳。
2. **flip 4.3ms** 是 vsync 量化（arm 落在 vblank 之间，均值≈半周期 8.3/2），正常行为，但 mark+flip 合计超预算导致错过 vblank 目标。
3. **WS 反射缓存 miss 每次 1055.61ms**（`refl cache: miss fixed_frag_lph_cph ... [592 hit, 2 miss]`）——冷缓存着色器编译停顿的来源之一；spvcache/aircache 在预热中。
4. **纹理重复包装仍在**：`newTextureWithDescriptor:iosurface ... [logged 24576 times]`——LRU 缓存只盖 `_vramOn`（VRAM-backed）纹理，WS 的系统内存 composite 表面每次仍走 import ioctl（CPU 开销在 ahead 提交线程）。

**A/B 未做**：ws_prio=0（关 HIGH 优先级）——影响新建队列，WS 不重建队列，需要重启后才能 A/B；优先级低于 flip/mark 的结构问题。

## NVMTLDriver-event-queue-fold.patch（commit `cb10978`，2026-12-30 中午部署待验证）

第二刀：折叠同队列跨 command buffer 的 event 等待，把 WS 的双 part 帧并回单 part。

**背景**：SCHEDCENSUS（`/tmp/nvmtl-schedcensus` 旗标，2026-12-30 12:56 开）显示：WS 提交 ~128-135 parts/s（60fps 下 1.25 part/帧），**submission worker 每部分 fence 等待 ~2.2ms**（= GPU 批时间 + 提交/唤醒，fence 等待占 worker 墙钟 40%）。稳态 present 全程 = take 15µs + mark 4.0ms + flip 4.8ms = **8.9ms > 120Hz 帧预算 8.3ms → 恒定 60fps**（gap 精确 16.73ms）。~25% 的帧分裂成 2 个 part，是 mark 均值被抬高的主因。

**根因**：Metal event 等待在记录期事件未 signal 时会把命令缓冲分裂成两次提交（`nvmtlRecordWait` → `nvmtlSealPartWithSignal restart:YES`）。已有折叠只盖 `self_`（本 cb 的 promise）和 `held`（事件当前 signaledValue 已 ≥ value）；当生产者是**同队列更早已提交的 cb**（CA 在帧间用 event 做围栏的常见形态）时，signaledValue 还没涨 → 白白分裂。而队列按提交顺序执行命令缓冲——这个等待本来就不需要分裂。

**内容**（`plugin/NVMTLEventSync.m`、`plugin/NVMTLObjects.m/h`）：

- 队列级 promise 注册表：生产者 cb 在 commit 时把 `_g79Promised` 发布到 `_queue->_g79PromiseReg`（每队列上限 96 条，FIFO 淘汰；淘汰只是保守地恢复分裂）。
- `nvmtlRecordWait` 新增第三折叠路径 `qprom`：同队列已提交 cb 承诺过 (event, ≥value) → 按已有 held 路径折叠（barrier/owed），不分裂。计数 G79C_WAITQFOLD。
- g79 事件计数并入 SCHEDCENSUS 3 秒行（`g79 events: waitsplit/waitqfold/waitheld/qreg`），/tmp/nvmtl.log 直接可观测。

**安全论证**：折叠只在生产者已 commit 后生效（commit 顺序 = 队列执行顺序，Metal 语义，插件的预约机制维持）；跨队列不折叠（GuC 不保证跨队列 FIFO，等待仍走分裂）；注册表淘汰条目只影响性能不影响正确性；事件值单调（Metal 语义），同事件更高值的等待不会误折叠。

**部署**：`cd ~/.capy/work/ssv-mtl && sudo bash ssv-install.sh --apply`（写系统卷 + bless 快照）+ /Library/GPUBundles/NVMTLDriverLib.bundle 同步更新（脚本内做）+ 重启。`--preflight` 0 failure。

**预期（重启后验证）**：parts/frame 1.25 → ~1.0，mark 4.0 → ~2.5ms，present 全程 8.9 → ~7.4ms < 8.3ms → **gap 8.3ms（稳 120fps）**。回退：`sudo ssv-install.sh --uninstall` 回到上一个 sealed 快照。

## 2026-12-30 下午：SysPool 生效 + wsprio A/B + 下一刀的方向

**SysPool（commit `5b904a3`）部署与调优**：

- `debug.intelxe.sys_pool_stats`：hits 21265 / gives 21367（≈100% 复用），池内 102 项 189MB，0 淘汰。
- **`sys_pool_zero=1`（默认）是个坑**：WC 内存上 bzero+flush 16MB 实测 ~20ms/次，比 Fresh 分配（6-9ms）还贵——HITCH-SUM 的 memalloc.vram>=1M 占比不降反平（15.4%）。用户体感无改善。
- **`sys_pool_zero=0` 后**：大分配 7.6-8.5ms → **2.36ms**（-69%），占比 15.4% → **5-8.7%**，用户确认"确实稍微改善了卡顿"。安全性论证：池化背对象的旧内容在 GPU 写完前不可能上屏或被读（writer fence → surface mark → flip 的顺序；CPU 读走 IOSurface 页面而非背对象）。已写进 xetune-boot.sh 每 boot 自动设 0。

**wsprio=0 A/B（2026-12-30 14:25 boot）**：exec→guc 305µs vs 321µs 无改善，guc->ring start 408µs vs 226µs 更差，发布占比反升——**无收益，已撤销**（xetune-boot.sh 的 A/B 行已删）。HIGH 优先级保留。

**present 路径的事实回答（flip 还是拷贝）**：最终上屏是 flip（显示引擎直扫 scan-out buffer，零拷贝）；但 WS 合成渲染进 IOSurface-backed image，再同提交 folded copy 16MB 到 scan-out buffer——每帧 ~48MB 内存流量（写+读+写），拷贝约占批时间（1.2ms）的 0.5-1ms。fence 等待链（worker 55-68% 墙钟）的大头就是这条 GPU 批时间。

**下一刀（phase 5 方向）**：合成直接渲染进 scan-out BO（表面存储换成 scanout 分配，app 交换链已有 ANV_BO_ALLOC_SCANOUT 先例），省掉每帧的 IOSurface→scan-out 拷贝：批时间预期 -40%、内存流量 -33%。要处理：SkyLight 截图/Dock 预览的 CPU 读回退（它们读 IOSurface 页面）、布局协商（linear/Tile4）、以及 scanout BO 与 CA 表面生命周期的绑定。

**当前状态小结（2026-12-30 15:00）**：四刀已部署（hint 强制、event 折叠、SysPool+zero=0、诊断自动化）；mark 9.4-11.5 → 5.8ms；分配 6.7-11.1 → 2.36ms；发布 268 → 8ms/s（SysPool 后更低）；worker fence 等待 55-68% 墙钟（= GPU 批链）是剩余大头；距离"90% 原生 / 稳 90fps+"的差距集中在 GPU 批时间（拷贝+双写）与 WS/CA 的帧生产节奏。
