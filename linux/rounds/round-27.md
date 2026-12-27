# Round 27 — 装机后：GPU 栈 / Wi-Fi / 性能 / 内置 EFI 修复（2026-12-27 ~ 28）

## 已完成

- 系统装进 p5（macOS 26.7 25G229），Setup Assistant 卡最后一步 → 按 440 README 用恢复模式终端 `touch /Volumes/<Data>/var/db/.AppleSetupDone` 跳过，进桌面。
- 核显驱动栈（440 仓库 GPU_and_Sleep，已放到 Windows 分区 `/Volumes/系统/GPU_and_Sleep` 与 U 盘 KINGSTON 分区）：
  - `install_gpu_and_sleep.sh` 装 IntelXeFB/NMXAccel/NMXAGDC → /Library/Extensions，NVMTLDriverLib → /Library/GPUBundles，LaunchDaemon，pmset，重建 AuxKC
  - EFI 切到 config-full.plist：IntelXe.kext ON、UEFIGraphicsFB.kext OFF、boot-args 加 `-intelxe_allow_mtl -nmxkeepmetal nmxgamma=1 intelxefb_hidpi=1 intelxe_surfvram=2 -intelxe_nogsc`
  - 结果：Metal 3 加速可用、120Hz 正常。
- Wi-Fi/蓝牙/性能补丁（efi-min/EFI/OC/config-full.plist 已更新，sha 见下）：
  - 新增 kext：HybridPM.kext（MTL HWP + PL4 守护）、ForbiddenItlwm.kext（8086:7e40）、IntelBluetoothFirmware.kext、BlueToolFixup.kext、BTLEAdvFixup-Tahoe.kext
  - boot-args 追加：`-btleadv -btleadvnodupfilter -itlawdlamsdurx -itlawdlamsdutx -itlwmwpa3 itlwm_he=1 itlwm_cc=CN -itlwmlidwake`
  - 更新包放在 Windows 分区 `/Volumes/系统/EFI-update/`（Kexts/ + config.plist + README.txt）
- 内置盘 EFI 分区 FAT32 损坏修复：fsck 把两个 kext 目录改名成 FSCK0000.000 →
  - `VoodooPS2Controller.kext/Contents/PlugIns/FSCK0000.000` → 改回 `VoodooPS2Keyboard.kext`
  - `VoodooI2C.kext/Contents/PlugIns/FSCK0000.000` → 按 bundle id（com.alexandred.VoodooI2CServices）改回 `VoodooI2CServices.kext`
  - 校验：所有 Kernel>Add 启用项的 Info.plist/可执行文件都在 ✓，无残留 FSCK* ✓
  - 内置 EFI 的 config.plist 与 efi-min/config-full.plist 语义完全一致（仅序列化不同）
  - 症状：OC 报 `OC: Plist Kexts\VoodooPS2Controller.kext\...\VoodooPS2Keyboard.kext\Contents\Info.plist` → `Halting on critical error`

## 待办

- 重启验证内置盘 EFI 启动（GRUB 菜单 "macOS (OpenCore)" 或 F9 → Boot From EFI File）
- 验证 Wi-Fi 是否可开、卡顿是否改善（`sysctl debug.hybridpm.limits debug.intelxe.slpc_max`）
- 后续：S0ixStandby/DeepIdleInputWake（睡眠）、RTLWireDriver（有线）、BOE 3004 面板 HiDPI override、Safari SSV
