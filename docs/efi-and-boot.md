# 前期工作：分区、OpenCore EFI、安装器 U 盘、GRUB（2026-12-25 ~ 12-27，CachyOS 侧）

这些是在 CachyOS（Linux）里完成的，原始脚本和中间产物在 CachyOS 的 `/home/wangyu/src/hp-xegfx/`（btrfs 分区，macOS 读不了）。这里按时间线记录做了什么、为什么，方便以后复现或继续。

## 1. 路线选择

- 对比了 WhateverXe（不支持 Xe-LPG）、WTLIntelGfx/XeGfx（i915 移植，MTL 仅 tester 报告）、CoreUltraGraphics（只有探测 kext）、intel-gpu-macos-driver（B580 独显为主，LNL 有分支）和 macbox（VM）。
- 结论：裸机装 macOS 26 + 440 的 0.1.7 黑苹果栈（IntelXe.kext MTL 分支 + IntelXeFB + NMXAccel/NVMTLDriverLib），这是同款 125H / 7D55 上唯一有实机验证的路线。

## 2. 分区

- CachyOS 在 `disk0s4`（btrfs，含 `@` 子卷），`disk0s5` 是 30G swap。
- 停用 swap → btrfs 在线缩小 120G → 删除 p5 → 缩小 p4 → 末尾新建 150G APFS（`disk0s5`，macOS 安装盘）。
- 不动 Windows（`disk0s3`）和 EFI（`disk0s1`）。

## 3. OpenCore EFI（装机阶段）

- OpenCore 1.0.8，SMBIOS MacBookPro16,2，SIP `0x0a43`，`amfi=0x80` 等 boot-args。
- 参考 440 仓库的 EFI 和 ThinkBook 14+ 125H 项目；装机阶段只留最小 kext 集：Lilu 1.7.2、VirtualSMC 1.3.8（SDK 26.5）、NVMeFix 1.1.3、VoodooPS2Controller 2.3.8（仅键盘）、RealtekRTL8111 3.0.0、UEFIGraphicsFB（后禁用）。
- 关键排查（第 1–23 轮）：
  - Recovery 镜像版本不对（macrecovery 默认给 Sequoia 15.4，kext 的 MinKernel 25.x 全被跳过）→ 换 Tahoe 26.7 镜像。
  - 内核在 `ApplePS2Controller` 之后确定性冻死：二分排除 PS2 kext（2.3.7/2.3.8/禁用）、RTL8111、EC 的 ACPI 访问（隐藏 EC0）、XHCI 隐藏等。
  - 第 14 轮：去掉 XHCI-unsupported、停用 UEFIGraphicsFB、按 440 装机配置对齐后系统活到用户态（WindowServer 启动）。
  - 第 21 轮：`PC00._CRS` 的 4G 以上 MMIO 窗口（SA NVS 表 M64B/M64L）倒挂 → 用静态 `_CRS` 补丁修掉（必要但不充分）。
  - 第 23 轮：缺 `_HID="display"` 的设备节点 → `SSDT-DISP` + `UEFIGraphicsFB` 补上，安装器 GUI 出现。
- DSDT 补丁（iasl 20260408 重编，350001 字节）：去掉 `If ((PCHS != 0x04))` 外壳、`PC00._CRS` 改静态值 `0x04000000` 并删掉 `If (^MC.xxx)`、`PC00.XHCI` 的 5 个 `If ((DVID == 0xFFFF))` 改 `If (Zero)`、隐藏 EC0 等；脚本在 `hp-xegfx/scripts/`（`patch-dsdt-*.py`、`build-dsdt.sh`、`make-madt.py`、`patch-config-*.py`）。

## 4. 安装器 U 盘（离线完整安装器）

- 校园网认证过不去 → 不用联网恢复，改为离线安装器：下载 `InstallAssistant.pkg`（18.38 GB，SHA1 与苹果目录一致），解包出 `Install macOS Tahoe.app`（含 `SharedSupport.dmg`）。
- 自写 dmg → HFS+ 转换器踩坑：BaseSystem 里约 1.3 万个文件是 HFS+ 压缩存储格式，转换器没解压导致 dyld 缓存损坏（panic 偏移固定 0x1fe33000）；改用 7-Zip 解压补齐。
- dyld 缓存属主必须是 root:wheel（uid 1000 会 panic）。
- U 盘（Kingston DataTraveler 100 G3）闪存不稳：换直连 5Gbps 口、多轮 sha256 全树校验、重拷坏文件。
- 最终 U 盘：p1 = EFI + 恢复环境，p2 = Install macOS Tahoe（离线安装器）。

## 5. 安装 macOS 与 440 驱动栈

- 安装器装到 APFS 分区；首次开机向导离线走完（装机 EFI 无 Metal，界面软件渲染，只有一帧）。
- 进桌面后安装 440 仓库的 `GPU_and_Sleep`（0.1.7 栈）：`install_gpu_and_sleep.sh`、`Library_Extensions`（IntelXeFB/NMXAccel/NMXAGDC）、`Library_GPUBundles`（NVMTLDriverLib + nvmtl）、`IntelXePower`（tune.sh + LaunchDaemon）、`Safari_SSV`、`DisplayOverride`、`Tools/hpmstat`。
- 用 `config-full.plist`（满血版 EFI 配置）替换装机配置；之后又更新过 5 个 kext + 新 config（`/Volumes/系统/EFI-update/`）。
- 外设：Wi-Fi Intel AX211（AirportItlwm 2.4.0 + itlwm patch）、蓝牙 IntelBluetoothFirmware 2.5.0、声卡 AppleALC（alcid=68）、触控板 VoodooI2C（加 MTL ID `0x7e788086`）+ VoodooI2CHID、有线 RealtekRTL8111、摄像头 HP 5MP（UVCAssistant 占用）。
- 睡眠：S0i2.1 深度睡眠（`DeepIdleInputWake.kext` 等）。

## 6. GRUB 简化（CachyOS 侧）

- 原来 GRUB 菜单有 10 个 EFI BootNext 项、CachyOS snapshots 子菜单、UEFI Firmware Settings、高级选项子菜单。
- `simplify-grub2.sh`：写 `/etc/grub.d/45_macos`（chainload `\EFI\OC\OpenCore.efi`）、补丁 `10_linux`（备份在 `/etc/grub.d.bak/10_linux.bak-orig`）、硬编码跳过 `GRUB_DISABLE_ADVANCED`、`grub-mkconfig -o /boot/grub/grub.cfg`。
- 结果：GRUB 只剩 3 项：`CachyOS Linux`、`Windows Boot Manager`、`macOS (OpenCore)`。
- OpenCore 选择器关闭：内置盘 EFI 的 `config.plist` 设 `ShowPicker=false`、`Timeout=0`，GRUB 选 macOS 后直接引导 macOS。
- Windows 侧可选：`bcdedit /set {bootmgr} displaybootmenu no`。

## 7. 内置盘 EFI 与 FAT32 损坏

- 内置盘 `disk0s1`（NO NAME，1.1GB）有 `EFI/Microsoft`（Windows）、`EFI/Boot/bootx64.efi`（= `EFI/cachyos/grubx64.efi`，GRUB fallback）、`EFI/cachyos/grubx64.efi`（内嵌 prefix `(,gpt4)/@/boot/grub`，配置在 btrfs 分区）。
- 从 macOS 往内置盘 EFI 拷文件时 FAT32 写坏过：`fsck_msdos` 把两个 kext 目录改名成 `FSCK0000.000`，OC 读不到 `VoodooPS2Keyboard.kext/Contents/Info.plist` 就停机（Halting on critical error）。已改回：`VoodooPS2Controller.kext/Contents/PlugIns/FSCK0000.000` → `VoodooPS2Keyboard.kext`，`VoodooI2C.kext/Contents/PlugIns/FSCK0000.000` → `VoodooI2CServices.kext`。
- 后来把 U 盘 `EFI/OC` 整个复制到内置盘 `EFI/OC`（不覆盖 `EFI/BOOT`、`EFI/cachyos`、`EFI/Microsoft`），GRUB 的 `macOS (OpenCore)` 项 chainload 它。

## 8. 原始文件

`hp-xegfx/` 里的 `PLAN.md`、`rounds/`、`scripts/`、`acpi/`（DSDT 各阶段版本、`SSDT-DISP.dsl`、原始 SSDT）、`reports/`（SysReport、EDID、Linux 基线）和 `logs/` 已从 CachyOS 的 btrfs 分区只读提取到本仓库的 [`linux/`](../linux/) 目录（见 [`linux/README.md`](../linux/README.md)）。大块安装器暂存目录和含序列号的 `config.plist`、OpenCore 日志、SMBIOS dump 未收录。
