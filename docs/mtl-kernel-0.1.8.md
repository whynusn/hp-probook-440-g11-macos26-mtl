# 内核态 MTL 移植调研：blackrion/intelxe-mtl（0.1.8 + Meteor Lake bring-up）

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
