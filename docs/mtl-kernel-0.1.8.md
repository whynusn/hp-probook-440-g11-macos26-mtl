# 内核态 MTL 移植调研：blackrion/intelxe-mtl（0.1.8 + Meteor Lake bring-up）

> 历程见 [journey.md](journey.md)；当前补丁索引见 [../patches/blackrion-mtl/README.md](../patches/blackrion-mtl/README.md)。

日期：2026-12-28。目标：把上游 0.1.8 的 `IntelXe.kext` 内核修复（`MEMORY_CAT_ERROR`、display boost 分步提频、workaround audit 等）带到本机 MTL（8086:7D55），替代 440 的闭源 0.1.7 fork。

## 结论

- `blackrion/intelxe-mtl`（分支 `mtl-bringup`，单 commit `7dcc9ed`）是 0.1.8 源码 + MTL bring-up，目标设备就是 8086:7D55（`docs/design/DESIGN-meteor-lake.md`、`MTL-M1b.md`）。
- 进度：**M1a/M1b 已实现**（平台描述、系统内存路径、xelpg PAT/MOCS、MTL LRC、GuC/HuC 固件、GGTT/PPGTT 系统页表、GEM_CREATE 系统放置、提交/复位）；**M2（ANV/Metal）、M3（内屏/IntelXeFB）、M4（媒体 GT/电源）仍是设计稿**。
- 本机已用 MacKernelSDK + 固定固件成功编译出 `IntelXe.kext` 0.1.8（含 `IntelXe-MTL` personality `0x7d558086`），host 测试通过；**未安装到 EFI**——缺 M3/M4，装上会失去 440 0.1.7 已有的内屏/媒体支持。

## 构建步骤（本机已验证）

```sh
# 固件：mtl_guc_70.bin（sha 7794f0b6…，GuC 70.53.0）、mtl_huc_gsc.bin（sha 3ea23f39…，HuC 8.5.4）、
#       bmg_guc_70.bin、bmg_huc.bin（从 0.1.8 构建树复制）
mkdir -p ~/.capy/work/mtl-fw && cd ~/.capy/work/mtl-fw
curl -fsSL -o mtl_huc_gsc.bin https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261019/i915/mtl_huc_gsc.bin
cp ~/.capy/work/build018/firmware/{mtl_guc_70.bin,bmg_guc_70.bin,bmg_huc.bin} .

cd ~/.capy/work/blackrion/kernel/IntelXe
python3 build.py --sdk ~/.capy/work/build018/external/MacKernelSDK \
    --firmware ~/.capy/work/mtl-fw --output ~/.capy/work/build-mtl --only IntelXe
# 输出 ~/.capy/work/build-mtl/IntelXe.kext（0.1.8，2.49 MB，x86_64）
```

## Host 测试（本机结果）

```sh
cd ~/.capy/work/blackrion/kernel/IntelXe/tests
c++ -std=c++17 -O1 -I.. -o /tmp/platform_test platform_test.cpp ../xe_platform.cpp && /tmp/platform_test
# PASS: 1877 checks, 0 failed (140 ids, 18 entries)
# probe_mtl_test: 27 checks passed
# probe_css_test: 24 checks, 0 failed
# mtl_m1a_test: MTL M1a passed
```

`mtl_m1b_test` 需要额外源文件（`xeGemCreateCheck`），`mtl_m4_test` 需要固件目录，未跑。

## 与 440 0.1.7 fork 的差距

440 的 0.1.7 二进制有这些 MTL 补丁，blackrion 0.1.8 源码里没有：

- `surfvram_ccs`、`sys_flat_ccs`、`sys_pool`、`suspend_d3hot`、`vcs_flush_ccs`、`ws_high_prio`
- 内屏（IntelXeFB MTL 显示路径）、媒体 GT（HuC/GSC 认证、VCS）——对应 blackrion 的 M3/M4

所以 0.1.8 内核要上本机，需要等 blackrion 完成 M2–M4，或拿到 440 的 MTL 分支源码。当前继续用 440 0.1.7 `IntelXe.kext` + 0.1.8 用户态/IntelXeFB 合并版。

## 2026-12-28 stage3 实机尝试与回滚

用 `xe-mtl.sh` 构建了完整 0.1.8 MTL bundle（`~/.capy/work/build-mtl/bundle`：`IntelXe.kext` 0.1.8 MTL personality `0x7d558086`、`IntelXeFB.kext` 0.1.8 UMA、`NMXAccel.kext` 0.1.8、`NMXAGDC.kext` 0.1.8、`GPUBundles/NVMTLDriver.bundle` 重编 M2 UMA 插件、nvmtl dylibs+conf+caches、`tests/mtl_smoke`+`mtl_cube_read`、`SHA256SUMS.txt`），`xe-mtl.sh check` 通过。执行 `xe-mtl.sh stage3 --efi-dir "/Volumes/NO NAME" --apply`（备份 `/Library/Application Support/intelxe-mtl-backups/20261228T071134110183Z-stage3`），重启后新栈加载：

```
io.github.yusufklncc.IntelXe (0.1.8) B87C2FCF-34D3-3744-B83B-E2D4758245E8
io.github.yusufklncc.IntelXeFB (0.1.8) 985FDA15-3D9A-38DA-AE2D-464CB82D3E3F
com.nullmoth.NMXAccel (0.1.8) 6A9EB5BA-BE6C-3D02-81D4-717913AA0F0A
com.nullmoth.NMXAGDC (0.1.8) 0EF2E84B-2055-3FA9-9CD1-AC2184638A6D
```

但实机不可用：

| 现象 | 证据 | 原因 |
|---|---|---|
| 亮度无法调 | 无 `debug.intelxefb_bl/blinfo/dmcinfo/psr/dc` sysctl；`fPanel.maximum=0` | blackrion IntelXeFB 只实现 DP AUX 0x340/0x700 背光；本机 MTL 面板用 MTL PWM（`BXT_BLC_PWM_CTL` 0xC8250），440 的 IntelXeFB 才有 `kModeMtlPwm` |
| ~6.6 fps | 5 s 33 次 flip；`debug.nmxaccel_mark_timeouts=127`；`debug.intelxe.surfvram=0`；WindowServer 日志 `surface upload (imported pages, implicit sync)=8958` / 20480 次提交 | blackrion 内核 `if (!plat->isDgfx) gSurfVram = 0`，M1b 明确拒绝 VRAM IOSurface 创建/导入（ENODEV），每个窗口 surface 都走系统内存上传；插件 M2 UMA 路径未完成 |
| WindowServer 被看门狗杀 | `WindowServer-2026-12-28-152511.ips`：`WATCHDOG ... WindowServer main thread unresponsive, 40 seconds since last successful checkin`（15:25） | 同上，surface 上传/合成卡死主线程 |
| Spotlight 崩 4 次（15:34） | `SIGABRT` in `Metal MTLReportFailure → MPSLibrary::MPSKey_Compile → MPSNeuralNetwork`；`mediaanalysisd` 崩 3 次 | 新插件/内核下 MPS 管线编译失败 |
| GPU 时钟读数异常 | `debug.intelxe.sensors` act 0 MHz / req 200 MHz；`iconservicesagent` 100% CPU、`WebKit GPU` 345% CPU | SLPC/传感器未适配（M4） |

回滚：`sudo bash ~/.capy/work/blackrion/tools/mtl/xe-mtl.sh rollback --apply`（需 EFI 挂在 `/Volumes/NO NAME`；exit 0）。恢复 EFI `config.plist` + `IntelXe.kext` 0.1.7、`/Library/Extensions/{IntelXeFB,NMXAccel,NMXAGDC}.kext`、`/Library/GPUBundles/nvmtl`、`nvmtl-allow.txt`，移除 `NVMTLDriver.bundle`、`NVMTLDriver.use-library`、guard plist/script，`kmutil create -n aux` 重建 AuxKC。重启后验证：

```
io.github.yusufklncc.HybridPM (0.1.7) A734958F-8CB5-38C6-BC4C-CA4543532282
io.github.yusufklncc.IntelXe (0.1.7) 411D4F79-F490-3B79-9752-93F39B61C862
io.github.yusufklncc.IntelXeFB (0.1.8) F8CAE21E-C3AA-3A56-82A9-0C85B619007E
com.nullmoth.NMXAccel (0.1.8) 975D8171-426A-3D21-BEDD-3CC9739DAE4F
com.nullmoth.NMXAGDC (0.1.5) BF56AECE-CD20-391A-81A8-44FA86A2D6A5
```

`debug.intelxefb_blinfo`: `mode mtl-pwm, allowed 1, bound 1, gamma 1, hw 27458 (1920..192000), ui 411/1024, linear 26312/65536 ... sets 2 (skip 26), restores 0, errors 0`；`dmcinfo` psr=2 dc=2；`pacing` 120.001 Hz；cool 档生效（PL1 15000 / PL2 30000 mW、epp 200、slpc_max 1200、disp_boost 0）；`nvrm610.conf` 保持新配置；`ANV_UFENCE=1`；菜单栏 App 运行、chronod 发布 control descriptor（`kind = com.whynusn.intelxepower.cool`）。

结论：blackrion 0.1.8 MTL 栈仍是 WIP（M2–M4 未完成），日常继续用 440 0.1.7 栈；bundle 保留在 `~/.capy/work/build-mtl`。下一步：把 440 的 MTL PWM 背光移植进 blackrion IntelXeFB（M3 部分）；iGPU 的 surfvram/system pool 路径（M2/M3）；MPS 管线编译失败与 SLPC 时钟（M4）。

## M3 进展：MTL PWM 背光移植（2026-12-28）

已在 blackrion 克隆的 `mtl-pwm-backlight` 分支（commit `94fd895`）把 440 合并版 `IntelXeFB` 的背光实现移植进 blackrion `IntelXeFB`，补丁与说明见 [`patches/blackrion-mtl/`](../patches/blackrion-mtl/README.md)。

- `IntelXeBacklight.h` 换成 440 的 `xebl` 版本（`kModeMtlPwm` + Intel HDR nits + VESA AUX + gamma 2.2）。
- `IntelXeFB.cpp` 增加 `IntelXeBacklightHandler`、`blInit`/`blWriteHwLocked`/`blAttachHandler`/`blDetachHandler`/`blRestoreLocked`/`blSetUiLevel`/`blSetLinearLevel`/`blInfo`、`debug.intelxefb_bl`/`blinfo`/`bl_gamma`，并接入 `blank`/`resumeDisplay`/`start`/`programMode`/`stop`。
- 适配：`fIsIgfx`/`fIsMtl` → `fUma`（fork 只匹配 7D55）；新增 `blDpcd()` 按需置 `AUX_POWER_REQUEST` 再调 `dpcdAt`；去掉 440 的 `dmSyncSchedule` 与 LNL 的 `IOSleep(18)`。
- 构建：`build.py --only IntelXeFB` → `~/.capy/work/build-mtl-bl/IntelXeFB.kext`（420496 字节，零警告）；host 测试 `mtl_display_test`（重写 `panel()` 测 `xebl`）、`pacing_test` 43、`scale_test` 38、`vrrvbl_test` 138、`vrrwindow_test` 400057、`edidhpd_test` 131、`plan_test` 285 全部通过。
- **未实机启动**：blackrion 栈还缺 iGPU surfvram（~6 fps 根因）、MPS 管线编译修复、SLPC 时钟，单修背光还不能日常用。

## 下一步：iGPU surfvram（~6 fps 根因）分析

440 0.1.7 fork 在本机（iGPU）上 surfvram 是开着的，证据（当前 440 0.1.7 栈）：

```
debug.intelxe.surfvram: 2          debug.intelxe.surfvram_mb: 2048
debug.intelxe.surfvram_ccs: 1      debug.intelxe.sys_flat_ccs: 1
debug.intelxe.sys_flat_ccs_async: 1  debug.intelxe.sys_pool: 1
surfvram 2 (budget 2048 MB): 334 backings, 725 MB; adopted 13904, refused 0; imports 92442, misses 198;
dirty 126208 (failed 689); page-offs 622, page-ons 0, scan-out page-offs 34, copy failures 0, 567897 us copying
tile4: live Tile4 backings 0, 0 MB (Flat-CCS 0, 0 MB, knob 1); page-offs Tile4 0 (CCS 0) / linear 622
```

- 440 的 iGPU surfvram backing 在系统内存里（字符串 `surfvram: surface %u plane %u -> %llu KB of sysmem (%llu MB in backings)`），由 `sys_pool`（clflushopt/movnti 的页池）分配，`sys_flat_ccs` 管 flat CCS（当前全是 linear backing，没有 Tile4/CCS）。
- blackrion 的差距：`IntelXe.cpp:1190 if (!plat->isDgfx) gSurfVram = 0;`、`xe_core.cpp` 里 `xeSurfAdopt`/import/dirty 对 iGPU 返回 `ENODEV`（`10274`/`10581`/`9931`），`xeSurfAdopt` 用 `vramAllocBo`/`vramClear`/DPA；M1b 明确写了 "VRAM IOSurface creation, import and dirty notification return ENODEV"。
- 需要做：给 surfvram 加系统内存 backing（`allocSys` 页 + PPGTT 映射 + 清零，替代 `vramAllocBo`/`vramClear`），`xeSurfCopy` 走 CPU/GPU 拷贝，去掉 iGPU 的 `gSurfVram = 0` 与 `isDgfx` 门，`INTELXE_CAP_SURFACE_VRAM` 对 iGPU 返回 `gSurfVram`；NMXAccel 侧 `nmxSurfVram` 的 vidmem 要接受系统内存 backing。这是 M2/M3 的主要工作量。

## M2/M3 进展：iGPU surfvram（2026-12-28）

已在 blackrion 克隆的 `mtl-uma-surfvram` 分支（commit `3704866`，基于 `mtl-pwm-backlight`）实现 iGPU surfvram，补丁与构建步骤见 [`patches/blackrion-mtl/`](../patches/blackrion-mtl/README.md)。

- `IntelXe.cpp`：MTL 7D55 不再强制 `gSurfVram = 0`。
- `xe_core.cpp`：`xeSurfAdopt` 在 iGPU 上分配 pinned 系统内存 BO（`allocSys` + `DmaMap`，WC，`placement=1`，跳过 `vramAllocBo`/`vramClear`/`gClearOk`）；`svCopyBo` 在 iGPU 上等 surface fence 后 CPU 拷贝（`md->writeBytes`/`md->readBytes`，linear only）；去掉 `SURFACE_VRAM`/`SURFACE_DIRTY` ioctl 与 `INTELXE_CAP_SURFACE_VRAM`/`_LAYOUT` 的 `isDgfx` 门。
- `nvrm-accel.cpp`：去掉 `nmxSurfVram`/`nmxSVAdoptPending` 的 `gNmxUMA` 门。
- `nvmtl_vk.c`：`nvmtl_vk_anv_vram`/`nvmtl_vk_surface_share_on` 不再要求 `!integrated`。
- 构建：`build.py --only IntelXe --surfvram 2`（把 `IntelXeSurfVramDefault=2` 写进 personality，stage3 boot-args 没有 `intelxe_surfvram=2`）+ `build-intelxe.sh kexts` + 重编 `NVMTLDriver`；bundle 在 `~/.capy/work/build-mtl-bl/bundle`，`xe-mtl.sh check` 通过；IntelXe host 测试全过。
- **未实机启动**。

**附注**：stage3 时的 Spotlight/mediaanalysisd `MPSLibrary::MPSKey_Compile → MTLReportFailure` SIGABRT 在 440 0.1.7 栈上同样出现（2026-12-28 20:12 Spotlight、20:19 mediaanalysisd，`Espresso::MPSEngine::mps_convolution_kernel::__launch`），不是 blackrion 内核特有，属于 0.1.8 用户态插件/翻译器的独立问题。

## 2026-12-28 21:09 stage3 实机运行：blackrion 0.1.8 MTL 栈成为日常系统

把 `mtl-pwm-backlight` + `mtl-uma-surfvram` 分支构建的完整 bundle（`~/.capy/work/build-mtl-bl/bundle`）用 `xe-mtl.sh stage3 --apply` 装进 EFI + `/Library` 后重启，新栈加载并可用：

```
io.github.yusufklncc.IntelXe (0.1.8) FFD9CA6A
io.github.yusufklncc.IntelXeFB (0.1.8) 292D15EF
com.nullmoth.NMXAccel (0.1.8) A57CC058
com.nullmoth.NMXAGDC (0.1.8) 0EF2E84B
```

- 背光 `mtl-pwm` 正常（`debug.intelxefb_blinfo` sets/restores/errors 0）。
- `debug.intelxe.surfvram=2`：`surfvram 2 (budget 2048 MB): 166 backings, 225 MB; adopted 9882, refused 0; imports 55347, misses 311; dirty 58421 (failed 2292); page-offs 361, page-ons 0, scan-out page-offs 10, copy failures 0 (timeouts 0), 1269252 us copying`；`tile4: layout cap 1 (VRAM2 reader pid 202); VRAM2 imports 55347, layout refusals 0; live Tile4 backings 0`。
- WindowServer 合成面是 surface 3（2560x1600，private image + fold 到 scan-out buffer，phase 4 engaged），不是 surfvram backing；sid 19（WindowServer 1894x1390）是 surfvram backing。
- 显示：2560x1600 @ 120 Hz，UI 1280x800 HiDPI；`debug.intelxefb_pacing` 120.001 Hz、flips 25.755 Hz、late 0。
- 用户反馈：展开「控制」面板或拖动窗口时出现「上下左右瞬间频繁移动」的撕裂/跳动，约 10 分钟后随热缓存消失；热缓存后流畅度回到 0.1.7 水准。

### 根因 1：NMXAccel surface wait 100 ms（已修）

blackrion 源码 `kSurfGpuWaitMs = 100`，官方 0.1.8 release 二进制是 800 ms（`otool` 验证：旧栈 `movl $0x320`，新栈 `movl $0x64`）。冷缓存编译着色器时一帧 100–800 ms，100 ms 超时后 present 把还在被 GPU 写的 scan-out buffer 翻上屏 → 撕裂/窗口跳动。实测新栈 `debug.nmxaccel_mark_timeouts=347`（旧栈 8 次），`mark_wait_max_us=101126`。

修复（`mtl-smooth` commit `c25b647`）：`gSurfGpuWaitMs = 800` + sysctl `debug.nmxaccel_surf_wait_ms`（RW，默认 800，clamp 10..2000）；同时补 IntelXeFB 光标 SAGV/transition 水位与 DDB 水位检查、把 `peek/pminfo/blinfo/edidinfo/hpdinfo/vrrinfo` 改为非 root 可读。补丁 [`patches/blackrion-mtl/IntelXeFB-NMXAccel-mtl-smooth.patch`](../patches/blackrion-mtl/IntelXeFB-NMXAccel-mtl-smooth.patch)。

### 根因 2：translator 被重签导致 spvcache 全部失效（已修）

spvcache 的 key 是 `libnvmtl_translate.dylib` 文件内容的 sha256（`NVMTLLibraryLoad.m: nvmtl_translator_cache_tag`）。bundle 里的 translator 之前被 `codesign -f -s -` 重签过，sha256 从官方 0.1.8 的 `c3aaddbd…` 变成 `8970f84a…`，于是 `/Library/GPUBundles/nvmtl/spvcache` 里 163 个官方 0.1.8 缓存（`sha256-c3aaddbd…`）全部用不上，新栈重启后每个着色器都要重新 SPIR-V → Intel ISA 编译（0.5–1.5 s/管线），这正是 347 次 mark timeout 和跳动的来源。

修复：bundle 的 `GPUBundles/NVMTLDriver.bundle/Contents/MacOS/libnvmtl_translate.dylib` 换回官方 0.1.8 原文件（**不再重签**，sha256 `c3aaddbd…` 字节一致），`nvmtl-air-dis` 也换回官方 0.1.8 版本；`spvcache` 里 163 个 `c3aaddbd` 条目直接复用。translator 源码与 blackrion 树完全一致（diff 无差异），只是构建/签名不同。

### 根因 3：descriptor buffer 模型默认值缺失（已修）

官方 0.1.8 release 插件用 `RELEASE=1 DESC_DEFAULT=buffer` 构建（`docs/design/DESCRIPTOR-MODEL.md` §18：buffer 模型对 app 默认开、WindowServer 保持 classic；CPU per draw 低 4–29%）。之前重编的 `NVMTLDriver` 没带 `-DNVMTL_DESC_DEFAULT_BUFFER=1`，日志是 `descriptor model CLASSIC (descriptor sets; default)`。

修复：用 `-DNVMTL_DESC_DEFAULT_BUFFER=1` 重编 `NVMTLDriver`（**不加** `-DNVMTL_RELEASE=1`：release 会 `nvmtl_release_forget_env` 丢掉 `ANV_UFENCE=1`，且 conf 文件不接受 `ANV_*` 键；非 release 只多日志/诊断，性能路径相同）。重编后 strings 含 `default (a build with DESC_DEFAULT=buffer)` / `default for WindowServer`；app 进程走 buffer 模型，WindowServer 仍 classic。

### 根因 4：cool 档 adaptive display boost 被 slpc_max 钳在 1200（已修）

`tune.sh` 已把三档都设为 `disp_boost=1`、`disp_boost_adapt=1`、`disp_boost_mhz=0`、`disp_boost_ms=200`、`disp_boost_idle_ms=400`、`disp_boost_misses=1`，cool 档 `slpc_profile=0`（否则 `dispGate()` 拒绝 boost）。但 0.1.8 的 `xeBoostClamp` 把 display lease 钳在 `slpc_max`（cool=1200），实测 `debug.intelxe.disp_boost_stats`：`steps 1000/1100/1200 a_grants 33 a_renewals 694 stepups 62 ineffective 31 held 20630 holdfails 16`——boost 升到 1200 仍清不掉错帧，随后进入 hold-off。

修复：blackrion `mtl-smooth` 追加 `debug.intelxe.disp_boost_max_mhz`（display boost 自己的上限，0 = slpc_max，clamp [RPn, RP0]；`slpc_boost` 的 10 s lease 仍受 slpc_max 约束）；cool 档设 `disp_boost_max_mhz=2200`，SLPC 持续上限仍是 1200、slpc_min 800、EPP 200、PL1 15 W / PL2 30 W 不变。boost 只在错帧时触发、按 0.1.8 的自适应规则分步升频（1500/1850/2200 或 1700/1950/2200），无效时自动 hold-off。

### 2026-12-28 22:05 stage3c 安装内容（等重启验证）

- `IntelXe.kext`：`disp_boost_max_mhz`（`build.py --only IntelXe --surfvram 2`，`IntelXeSurfVramDefault=2`）。
- `IntelXeFB.kext`：光标 SAGV/DDB 水位 + 可读诊断（`068d80d9`）。
- `NMXAccel.kext`：800 ms surface wait + `debug.nmxaccel_surf_wait_ms`（`0f5cb7d6`）。
- `NVMTLDriver.bundle`：`-DNVMTL_DESC_DEFAULT_BUFFER=1` 重编插件 + 官方 0.1.8 translator（`c3aaddbd…`，字节一致）+ 官方 `nvmtl-air-dis`。
- `tune.sh`：cool `disp_boost_max_mhz=2200`，`debug.nmxaccel_surf_wait_ms=800`。

重启后验证清单：

```sh
sysctl debug.nmxaccel_surf_wait_ms          # 800
sysctl debug.intelxe.disp_boost_max_mhz     # 2200 (cool)
sysctl debug.intelxe.disp_boost_stats       # steps 1500/1850/2200 或 1700/1950/2200；a_floor_mhz 可到 2200
sysctl debug.intelxe.sensors                # boost 时 act 2200；空闲 800
sysctl debug.nmxaccel_mark_timeouts         # 冷启动编译风暴期间应接近 0（不再 100 ms 超时翻未画完的帧）
ls /Library/GPUBundles/nvmtl/spvcache | sed 's/.*sha256-//' | cut -c1-12 | sort | uniq -c   # 只有 c3aaddbd
log show --last 10m --style compact --predicate 'process == "WindowServer" AND eventMessage CONTAINS "descriptor model"'  # CLASSIC (default for WindowServer)
log show --last 10m --style compact --predicate 'eventMessage CONTAINS "descriptor model BUFFER"'                        # app 进程 BUFFER
sysctl debug.intelxefb_pminfo               # CUR_WM_SAGV/CUR_WM1-5/PLANE_WM1_0/PLANE_WM1_SAGV/PLANE_BUF_CFG1/underruns
sysctl debug.intelxefb_blinfo               # mode mtl-pwm, errors 0
```

## 2026-12-28 22:20 重启后验证与下一轮（stage3d）

stage3c 重启后验证：

- `debug.nmxaccel_mark_timeouts: 0`（`mark_wait_max_us 432000`，800 ms wait 生效，不再 100 ms 超时翻未画完的帧）。
- `debug.intelxe.disp_boost_max_mhz: 2200`，`disp_boost_stats` 出现 `steps 1500/1850/2200`，boost 时 `debug.intelxe.sensors` 实测 `act 1850` → `act 2200`（GuC 接受 min > max，按固定频率跑）。
- spvcache：173 个条目全部 `c3aaddbd`（163 个官方 0.1.8 缓存 + 启动时新编译 10 个），缓存复用生效。
- 插件日志：app 进程 `descriptor model BUFFER asked by default (a build with DESC_DEFAULT=buffer)`；WindowServer `descriptor model CLASSIC (descriptor sets; default for WindowServer)`。
- `debug.intelxefb_pminfo`：`CUR_WM_SAGV 0x80020018`、`CUR_WM1-5 0`、`PLANE_WM1_0 0x8000802b`、`PLANE_WM1_SAGV 0x80010055`、`underruns 0`；`blinfo` 正常。
- 但 `debug.nmxaccel_surf_wait_ms` 不存在：注册语句写在了 `#else`（非 NMX_ACCEL）分支，已移到 `#ifdef NMX_ACCEL` 分支并重编 NMXAccel（commit `4251c2f`）。

用户反馈：有一些改善，但没有突破性提升。进一步定位到两个大问题：

### 问题 A：沙盒化的 WebKit GPU 进程加载不到 Metal 驱动（软件渲染 200% CPU）

`com.apple.WebKit.GPU`（Clash Verge 的 WKWebView 界面、Safari 等）日志：

```
Error loading /Library/GPUBundles/NVMTLDriver.bundle/Contents/MacOS/NVMTLDriver (65):
dlopen(...): tried: '/Library/GPUBundles/NVMTLDriver.bundle/Contents/MacOS/NVMTLDriver'
(file system sandbox blocked mmap() of ...)
```

`com.apple.WebKit.GPUProcess.sb` 只允许从 `/System/Library/{Extensions,...}`、`/usr/lib` 和 cryptex 映射代码。blackrion `xe-mtl.sh stage3` 把插件装在 `/Library/GPUBundles/NVMTLDriver.bundle` 并创建 `NVMTLDriver.use-library`，NMXAccel 因此发布 `MetalPluginName="../../../Library/GPUBundles/NVMTLDriver"`；Metal 先找 `/Library/GPUBundles` 再找 `/System/Library/Extensions`，且不会回退 → WebKit GPU 进程没有 Metal 设备，退回 CPU 软件渲染（实测 200% CPU，Clash Verge 窗口）。

旧栈的 `ssv-install.sh` 方案正是为此：系统卷 `/System/Library/Extensions/NVMTLDriver.bundle` 放一份副本，`/Library` 副本改名 `NVMTLDriverLib.bundle`（不遮蔽系统副本），删掉 `NVMTLDriver.use-library` → NMXAccel 发布 `MetalPluginName="NVMTLDriver"`（Metal 在 `/System/Library/Extensions` 解析）→ 所有进程（含沙盒）都加载系统卷副本。

修复（stage3d）：用 `~/.capy/work/ssv-mtl/` 构建系统卷布局：官方 0.1.8 system-layout（可重定位的 Mesa/编解码库 + 官方 translator `c3aaddbd`）替换成我们的 blackrion 插件（`DESC_DEFAULT_BUFFER=1` + UMA surfvram）和我们的 Mesa（`c6ad988e`，与 `/Library/GPUBundles/nvmtl` 一致），重签、重算 SHA256SUMS，`ssv-install.sh --apply` 装进系统卷并 bless 新快照；`/Library/GPUBundles/NVMTLDriver.bundle` 改名 `NVMTLDriverLib.bundle`，删除 `NVMTLDriver.use-library`。

### 问题 B：cool 档 adaptive display boost 大部分时间在 hold-off

`disp_boost_stats`（22:20）：`a_grants 45 a_renewals 495 stepups 32 stepdowns 3 effective 5 ineffective 21 inconclusive 5 tops 2 held 5972 hold_total_ms 379000`。原因：本机错帧率由 app 的 present 相位决定（present 到下一个 vblank 平均只有 4.17 ms，GPU 工作 7–14 ms 几乎必然错过下一个 vblank），即使升到 2200 错帧率仍高于 base 的 50%，adaptive 规则判 `ineffective` 后 hold-off（2 s 起、翻倍到 30 s），GPU 大部分时间仍在 1200。实测 balanced（1650 MHz）31 fps vs cool（1200 MHz）24 fps。

修复：cool 档 `disp_boost_adapt=0`（0.1.7 的 plain lease：每次错帧续 200 ms 的 RP0 2200 lease，错帧停止 200 ms 后回到 slpc_max 1200；`disp_boost_max_mhz=2200` 仍生效）。balanced/performance 保持 adaptive=1。

### stage3d 安装内容（等重启验证）

- `NMXAccel.kext`：`debug.nmxaccel_surf_wait_ms` 注册修复（`89e495b9`）。
- `tune.sh`：cool `disp_boost_adapt=0`。
- 系统卷 `/System/Library/Extensions/NVMTLDriver.bundle`：blackrion 插件（`dd6ec1ce`）+ 我们的 Mesa（`c6ad988e`）+ 官方 translator（`c3aaddbd`）+ 官方可重定位编解码库。
- `/Library/GPUBundles/NVMTLDriverLib.bundle`（原 `NVMTLDriver.bundle` 改名），无 `NVMTLDriver.use-library`。

重启后验证：

```sh
ioreg -r -c NMXAccel -d 1 -w0 | grep -E 'MetalPluginName|NMXMetalPluginFrom'   # NVMTLDriver / system volume
sysctl debug.nmxaccel_surf_wait_ms                                            # 800
sysctl debug.intelxe.disp_boost_adapt debug.intelxe.disp_boost_max_mhz        # 0 / 2200
sysctl debug.intelxe.disp_boost_stats                                         # grants/renewals/boosted_ms 增长，adapt 0
ps -Ao pid,pcpu,comm | grep -E 'WebKit.GPU|iconservicesagent'                 # WebKit GPU 不再 200%
log show --last 5m --style compact --predicate 'process == "com.apple.WebKit.GPU" AND eventMessage CONTAINS "NVMTL"'  # descriptor model BUFFER
```
