# XeGfx on HP ProBook 460 G11 (Core Ultra 5 125H, 8086:7D55)

目标：裸机 macOS 26 Tahoe + XeGfx 驱动，GPU 加速桌面。
协作方式：方案 B（回合制）。Linux 侧（Capy）负责代码、补丁、脚本、日志分析、清单；macOS 侧（WangYu）负责重启、运行脚本、把日志带回。

## 1. 本机硬件（Linux 实测）

| 项目 | 值 |
|---|---|
| 机型 | HP ProBook 460 16 inch G11 Notebook PC，board 8C84，BIOS W72 Ver. 01.03.04 (2024-09-06) |
| CPU | Intel Core Ultra 5 125H（Meteor Lake，14C/18T：4P+8E+2LPE），30 GB RAM |
| iGPU | `8086:7D55` rev 08，subsystem `103c:8c84`，i915 + SR-IOV 7 VF（裸机 macOS 用 PF `00:02.0`） |
| 内屏 | BOE 3004，2560×1600 eDP，DTD1 120.0018 Hz (552.93 MHz)，DTD2 60.0020 Hz (276.47 MHz)，345×215 mm，48–120 Hz |
| Wi-Fi | Intel AX211 CNVi `8086:7e40`（subsystem `8086:0094`） |
| 蓝牙 | `8087:0033`（AX211） |
| 声卡 | Realtek ALC236 `0x10ec0236`（subsystem `103c:8c8e`）+ Intel HDMI `8086:7e28` |
| 触控板 | ELAN07E3 `04F3:32F5`，I2C HID，控制器 `8086:7e78` |
| 有线网卡 | Realtek RTL8111/8168 `10ec:8168` |
| NVMe | KIOXIA KBG50ZNV1T02 1 TB |
| 电池 | BAT0（HP），`/sys/power/mem_sleep = [s2idle]`（无 S3） |
| Secure Boot | 关闭（efivar SecureBoot = 0） |
| 磁盘 | p1 EFI 1G vfat；p2 MSR 16M；p3 NTFS 300G（Windows 11）；p4 btrfs 622.9G（CachyOS，剩 211G）；p5 swap 30G（未使用，zram 在用） |
| 现有引导 | UEFI：Windows Boot Manager + cachyos (grub) |

## 2. 参考仓库（已克隆）

| 路径 | 内容 | 用途 |
|---|---|---|
| `~/src/WTLIntelGfx` | upstream `v0.0.48`（main），XeGfx/XeGfxAccel/XeGfxAGDC/XeGfxIntelFB/plugin/translator/userland | 上游基线、文档、构建脚本 |
| `~/src/xegfx-thinkbook14plus-mtl` | samwu07，ThinkBook 14+ 155H（7D55），macOS 15.8.1，OpenCore 1.0.8，v0.0.48 | 完整脚本：metal-stack 0–10、xegfx stages、opencore builder、bt/touchpad/battery/brightness/cpuname/fbreloc |
| `~/src/reference/xegfx-thinkbook14plus-mtl-125h` | bayernliga123，ThinkBook 14+ 125H（7D55），macOS 26.7.3，OpenCore 1.0.9，SIP 0x0a43，AMFI on（NMTrust 1.0.2） | **最接近的 125H 参考**：XeGfx 0.0.61、XeGfxIntelFB 0.9.48、XeGfxAccel 0.9.22、XeGfxAGDC 0.1.5、NVMTLDriver r80、NMTrust 1.0.2；source-only，无预编译 |

## 3. 关键差异（HP vs ThinkBook 125H fork）

| 项目 | ThinkBook 14+ 125H | HP ProBook 460 G11 | 适配动作 |
|---|---|---|---|
| 子系统 ID | `17aa:384c` | `103c:8c84` | `shim/src/xnu/xg_kext.cpp:787` 和 `kexts/XeGfxIntelFB/intelfb.cpp:1364` 有 `17aa:384c` 的 HDMI 特判；必须改成 `103c:8c84` 或通用化/先禁用 HDMI Pipe B。**不要伪造子系统 ID** |
| 面板 | Tianma `0x51a1:0x07e7`，2560×1600@90Hz，312×195 mm | BOE 3004，2560×1600@120Hz，345×215 mm | 不要照搬 `config/DisplayVendorID-51a1/DisplayProductID-7e7`；XeGfxIntelFB 的 EDID/时序/尺寸按 BOE 面板适配；先 60Hz 验证，再试 120Hz |
| Wi-Fi | `8086:7e40` AX211 | 同款 | 可用 ForbiddenItlwm 0.7.1 或 AirportItlwm 2.4.0（VedCloud）+ OpenCore patch |
| 蓝牙 | `8087:0033` | 同款 | IntelBluetoothFirmware + IntelBTPatcher 2.5.0 + BlueToolFixup 2.7.2 + NVRAM keys |
| 声卡 | LatSOFAudio 1.6.19（Lenovo） | Realtek ALC236（`103c:8c8e`） | AppleALC + layout-id（需查 ALC236 在 HP 上的可用 layout-id） |
| 触控板 | SYNA2BA6 / Goodix GXTP5100 | ELAN07E3（`04F3:32F5`） | VoodooI2C 2.9.1（patch MTL ID `8086:7e78`）+ VoodooI2CHID；ELAN 可能不需要 Goodix 补丁 |
| 有线网卡 | `8086:550b` | Realtek RTL8111 `10ec:8168` | RealtekRTL8111 kext |
| NVMe | UMIS 512GB | KIOXIA KBG50ZNV1T02 1TB | NVMeFix（可选） |
| BIOS | Lenovo NJCN67WW + SREP 解锁 DVMT 128M 等 | HP W72 01.03.04 | HP BIOS 选项未知；DVMT/显存可能不可调，用 XeGfxProbe 读 GGC；Secure Boot 已关 |
| 电池/EC | SMCBatteryManager 1.3.8 | HP EC 未知 | 需分析 HP DSDT；可能需 ECEnabler 或 SMCBatteryManager |
| 睡眠 | 无 S3，仅 S0ix；XeGfx 无 suspend/resume | 同样 `[s2idle]` | 睡眠预期不可用，先不投入 |

## 4. 技术路线

- **目标系统**：macOS 26.7.3 Tahoe（Intel 最后版本；125H fork 与 #42 都在 26.7.3 验证；upstream v0.0.48 也在 26.7.3 beta 验证）。
- **驱动基线**：`bayernliga123/xegfx-thinkbook14plus-mtl-125h`（XeGfx 0.0.61）作为起点，因为它是唯一在 125H + Tahoe 26.7.3 上跑通的完整源码树；HP 适配点见上表。
- **引导**：OpenCore 1.0.8/1.0.9，先放 U 盘测试；稳定后再写入内置 EFI（保留 Windows/CachyOS 启动项）。
- **安全策略**：SIP `0x0a43`，AMFI 保持开启（NMTrust 1.0.2）；不降 AMFI。

## 5. 分阶段计划

### Phase 0 — 准备（Linux/Windows 侧，当前）
- 备份重要数据（分区操作前）。
- 决定 macOS 分区方案（见 Round 0）。
- 准备 U 盘（≥16GB，最好 32GB，exFAT）：OpenCore + macOS Recovery + 交换日志。
- 检查 HP BIOS（F10）：Secure Boot 关闭、VT-x 开、DVMT/显存/Graphics 选项（若有，记录）。
- 准备 OpenCore EFI：OpenCore、Lilu、VirtualSMC、AppleALC、VoodooPS2、VoodooI2C 2.9.1（patch `8086:7e78`）、VoodooI2CHID、AirportItlwm 2.4.0 / ForbiddenItlwm 0.7.1、IntelBluetoothFirmware 2.5.0、IntelBTPatcher 2.5.0、BlueToolFixup 2.7.2、SMCBatteryManager 1.3.8、RestrictEvents 1.1.6、NMTrust 1.0.2、AMFIPass 1.4.1（自备）、NVMeFix、UEFIGraphicsFB、RealtekRTL8111。
- 生成 SSDT（SSDT-PLUG-ALT、SSDT-PNLF、SSDT-EC-USBX 等）与 SMBIOS；分析 HP DSDT。
- 生成 config.plist（参考 ThinkBook `opencore/build_clean07.py` 的结构）。

### Phase 1 — 安装 macOS（macOS 侧，第 1–2 轮）
- U 盘启动 OpenCore → macOS Recovery → 磁盘工具格式化 APFS 分区 → 安装 macOS 26.7.3。
- 首次进入系统：运行 `round-01-collect.sh`，收集 ioreg / system_profiler / kextstat / nvram / csrutil / 磁盘信息到交换介质。
- 验证基础外设：Wi-Fi、蓝牙、声卡、触控板、电池、亮度（先不装 XeGfx）。

### Phase 2 — 构建 XeGfx 栈（macOS 侧，第 2–4 轮）
- 安装 Xcode CLT（15.4/15.5 SDK）、MacPorts LLVM 20、meson、Rust、Python 3。
- 拉取源码：125H fork、`~/src/xe-src`（linux/freebsd/drm-kmod/linux-firmware）、OGKM 615.78.08、Vulkan-Headers、Mesa/libdrm。
- 按 fork README 构建：XeGfx.kext、XeGfxIntelFB、XeGfxAGDC、XeGfxAccel、NVMTLDriver、libnvmtl_translate、libvulkan_intel、libdrm。
- 先跑 host 测试（fbreloc/test_fbreloc.py 等），再装 kext。

### Phase 3 — HP 适配（第 4–8 轮）
- 改子系统 ID 特判：`17aa:384c` → `103c:8c84`（或通用化）；先禁用 HDMI Pipe B，专注内屏。
- 面板：BOE 3004 EDID 解析；XeGfxIntelFB 的 EDID/时序/尺寸；先 60Hz 验证，再试 120Hz。
- 跑 stages 1–7：`run-xegfx-stages.sh 2` → 4 → 6 → 7；收集 XeGfxProbe（GGC、stolen、GGTT、pipe A、panel timing）。
- 桌面：XeGfxAccel + plugin + Mesa ANV + desktop-on.sh；验证 WindowServer 合成、零拷贝 flip、帧率。
- 外设：Wi-Fi、BT、ALC236 AppleALC layout-id、ELAN 触控板、电池、亮度。
- 稳定性：I-116（重磁盘读 panic）、长时间运行、重启循环。

### Phase 4 — 日常化
- OpenCore 写入内置 EFI（保留 Windows/CachyOS 启动项）；备份 EFI；恢复方案（Safe Mode、另一个 boot entry）。
- 文档化。

## 6. 回合制协议

- 每轮：Linux 侧准备 `rounds/round-NN/`（脚本 + 清单 + 预期输出）；macOS 侧运行脚本，把输出写到交换介质；重启回 CachyOS；Linux 侧读取分析，产出下一轮。
- 交换介质：U 盘 exFAT（`XEGFX-EXCHANGE/`），或之后建 2GB exFAT 分区。当前 `/boot/efi` 是 root-only，需要 sudo 才能写。
- 每轮脚本：`set -euo pipefail`、日志时间戳、失败保留现场。

## 7. 当前状态

- [x] 克隆 upstream、ThinkBook 155H、ThinkBook 125H fork
- [x] Linux 侧硬件基线采集（`reports/linux-baseline.txt`）
- [x] Round 0：分区完成（p4 btrfs 502.9G，p5 Apple APFS 150G，p5 swap 已删，zram 保留）；U 盘 KINGSTON 64G 已准备
- [x] Round 1 准备：OpenCore 1.0.8 EFI（`efi/EFI`，已复制到 U 盘）+ macOS 26.7 Recovery（`com.apple.recovery.boot`）+ 采集脚本（`scripts/round-01-collect.sh`）
- [ ] Round 1：从 U 盘启动 OpenCore → 安装 macOS 26 Tahoe → 运行采集脚本
  - 第 1 次：Recovery 是 macOS 15.4（kernel 24.4）与 kext MinKernel 25.x 不匹配 → 已换 macOS 26.7 Recovery
  - 第 2 次：OEM MADT 全是 x2APIC（type 9）→ XNU 数不到 CPU → 已用 `APIC-HP-8C84.aml` 替换（`scripts/make-madt.py`）
  - 第 3 次：进内核但卡在 VirtualSMC efend 之后，ACPI 报 `[PCHA]/[PCHS]/[U4SE] AE_NOT_FOUND` → 根因：OEM DSDT 有 5 个顶层 `Scope` 指向模块级 `If` 里才创建的设备（HDAS×2、I2C1、I2C0×2），Apple ACPICA 第一阶段解析失败 → 整张 DSDT 被丢弃
  - 第 4 次：用 iasl 20260408 重新编译打过补丁的 DSDT（`scripts/build-dsdt.sh`：C1/C2/C3/C5/C6/C7/C8/C9 + 去掉 C2 外壳 + 修 EC00 Switch + 绝对路径 + 前向 External），`ACPI > Add DSDT.aml` 替换 OEM DSDT；`ACPI > Delete` 增加 PLT_RTD3、HP_XHC_P；禁用 UEFIGraphicsFB。已写入 U 盘，等用户重启验证
  - 第 5 次：补 `SSDT-EC-USBX-LAPTOP.aml`（假 EC ACID0001 + USBX）+ NVRAM `prev-lang:kbd`/`run-efi-updater`。内核走到 PCI/NVMe/APFS/PS2 后仍停在 ApplePS2Controller 发布行（与第 4 次一致，_Q09 这次未出现）。分析确认：EC 的 `_REG`/`ECRI`/`ITLB`/`_Q09` 报 `AE_BAD_PARAMETER` 的模式是 **仅 16 位 EC 字段访问失败**（BFC/BDC/LB1/LB2），1 字节访问（CRZN/PHTP 写）成功 → AppleACPIEC 拒绝 >1 字节访问，440 G11 靠 `ECEnabler.kext` 解决
  - 第 6 次：加入 `ECEnabler.kext`（440 repo 原版 1.0.6，Kernel>Add 在 VirtualSMC 之后），UEFI Quirks 对齐 440（`UnblockFsConnect=True`、`EnableVectorAcceleration=True`）。ocvalidate 通过，已同步 U 盘（config sha256 cc2c48e6…），等用户重启验证：看 EC 报错是否消失、启动是否走出更远（目标：AppleEFIFramebuffer 接管 → Recovery GUI）
  - 第 6 次结果：ECEnabler 注入成功（日志确认）但 ITLB `BFC` 16 位读仍报错、卡点不变。重新评估：EC 报错应为非致命噪音（440 README 硬件表没有电池行，440 装机大概率同样打印这批错误照样进安装器）。真问题是 ApplePS2Controller 发布后屏幕静止：候选解释①启动已完成在等显示（无帧缓冲驱动，WindowServer 起不来）②某 kext start 卡死
  - 第 7 次：启用 `UEFIGraphicsFB.kext`（GOP 帧缓冲；ThinkBook 07Y 参考 EFI 即启用状态）。已同步 U 盘（sha256 8174bd08…）。启动时让用户连按 Caps Lock 看指示灯是否响应（区分"活着等显示"与"真挂死"）；若仍冻结则下轮禁用 RealtekRTL8111 二分
  - 第 7 次结果：仍冻在同一行且 Caps Lock 灯无反应 → 排除"活着等显示"，指向 PS2/i8042 路径。HP 的 i8042 由 EC 代理 → 推断：AppleACPIEC 的 16 位 EC 事务失败发生在事务中间，EC 命令接口被半完成事务卡死 → i8042 死 → ApplePS2Keyboard::start 永久等待。440 能过是因为其 ECEnabler 真生效；我们这边注入成功却未生效（待查）
  - 第 8 次：DSDT 补丁 `patch-dsdt-hide-ec.py` 把 EC0 在 Darwin 下隐藏（_STA→XSTA + 新 _STA 返回 0），装机阶段不让任何 ACPI 驱动碰 EC → 不再产生半完成事务。DSDT 350029 字节 sha256 209f4d07… 已同步 U 盘。判据：走出 PS2 行 + Caps Lock 灯亮 = 推断成立；仍冻结则下轮禁 VoodooPS2Controller 二分 + 换 Lilu DEBUG 查 ECEnabler；build-dsdt.sh 完整管线暂报错（ps1 阶段），本轮在既有 fixed.dsl 上直接打补丁
  - 第 8 次结果：EC 噪音完全消失（隐藏补丁生效）但冻结点一字未变、Caps Lock 仍死（OpenCore 菜单阶段灯正常）→ **EC ACPI 访问不是卡死原因**，该理论否定。PS2 栈成头号嫌疑
  - 第 9 次：把 VoodooPS2Controller 从 ThinkBook 定制 2.3.7（macOS 15 构建）换成 440 的官方 2.3.8（Tahoe 26.7.4 实测）。efi-min/efi 已换；U 盘被拔出待插回同步。判据：走出+灯亮=修复；走出+灯死=PS2 硬件路径问题（USB 键盘顶上）；仍冻=下轮整体禁 PS2 二分。附加：冻结 3 分钟后短按电源键判系统死活
  - 第 9 次结果：2.3.8 注入成功仍冻同一行；现场观察：USB 鼠标有电、内置键盘背光亮（EC 固件活着）但全部无输入 → 不是 kext 构建问题。两种可能：A=PS2/i8042 与本机 EC 交互问题；B=卡点在 PS2 之后的驱动（PS2 行只是最后被打印的行）
  - 第 10 次：二分——禁用 VoodooPS2Controller（parent+plugin）+ RealtekRTL8111（config sha256 6b4fe781… 已同步）。走出→下轮恢复其一以定位；仍冻（PS2 行消失属正常）→ 下轮查 USB/XHC（440 有 USBToolBox+UTBMap 我们没有）
  - 第 10 次结果：仍冻在 ktrlage 行（PS2/RTL 禁用后最后行变为 ktrlage_register_subsystem_strings）。PS2 与 RTL8111 均排除。已排除清单：PS2（两构建+禁用）、RTL8111、EC ACPI 访问、UEFIGraphicsFB、ECEnabler、假 EC SSDT。电源键短按无反应=内核真挂死
  - 第 11 次：向 440 InstallOnly 对齐——补 USBToolBox+UTBMap（MTL USB 映射）、SimpleHDA（替代原生 AppleHDA 控制器）、AppleALC、RestrictEvents、SMC 三件套，恢复启用 PS2(parent+Keyboard) 与 RTL8111。config sha256 9a73d961… 已同步。走出→装机可继续（后补归因）；仍冻→转向 ACPI/DSDT 差异或逐设备隐藏
  - 第 11 次结果（突破）：屏幕首次越过旧卡点——PS2 两行之后出现 AppleALC(no layout-id，正常)、SMCSuperIO(正常)、USBToolBox XHC 匹配失败×2(作者确认非致命，有通知兜底)。旧卡点大概率=原生 AppleHDA 对 7E28 音频挂起，被 SimpleHDA+AppleALC 绕开。两个新发现：(a)440 在 00:1f.3 注入 device-id=51C8（他们的音频也是 7E28）(b)Tahoe 的 AppleUSBXHCIPCI 原生匹配不含 MTL 7E7D/7EC0 → 本机 USB 无驱动
  - 第 12 次：加 XHCI-unsupported.kext v0.9.2（800-series 条目含 7ec0/7e7d→AppleUSBXHCISPT）+ DeviceProperties 音频 device-id=51C8。config sha256 e18709cf… 已同步。走出→装机；仍冻→下轮禁 USBToolBox/UTBMap 隔离
  - 第 12 次结果：屏幕与第 11 次相同（冻在 USBToolBox 4 行消息后）。读 USBToolBox 源码确认其等待有界（默认 1s+通知兜底）→ 卡点不在它 → 嫌疑转向下一个启动的驱动：AppleUSBXHCIPCI（Tahoe 有 IOPCIClassMatch=0x0c0330 兜底）对 MTL xHCI start() 挂起——统一解释第 4-12 次所有冻结点
  - 第 13 次：DSDT `patch-dsdt-hide-xhci.py` 把 00:14.0 xHCI 在 Darwin 下隐藏（_STA=0）。DSDT 350055 字节已同步 efi-min/efi；U 盘被拔出待插回。判据：走出且系统活（Caps Lock 灯/软关机/GUI）= XHC 实锤，装机期保持隐藏；仍冻在 PS2 两行 → 下轮 ReleaseUsbOwnership=False 或隔离 7EC0
  - 第 14 次：第二次 440 全面对齐。调研突破：440 仓库（同 125H/7D55）实际用 yusufklncc `intel-gpu-macos-driver` 系的 IntelXe.kext+IntelXeFB+NMXAccel 跑 Tahoe 26.7.4 **Metal 3 满血**，且其 InstallOnly 装机 EFI **不带任何显卡 kext**——安装器由 macOS 自带 generic display driver 在固件 GOP 上显示（上游 README 点破）。本轮：回滚 XHCI 隐藏（DSDT 209f4d07…）、移除 XHCI-unsupported、停用 UEFIGraphicsFB、新增 IntelSSTDMIC/BrightnessKeys/VoodooI2C(+插件)/VoodooI2CHID、+SSDT-AWAC/XOSI/GPRW 及 _OSI→XOSI、GPRW→XPRW 重命名、AppleXcpmExtraMsrs→False、Cpuid1Data→0x706E5(440 同款)、boot-args 对齐 440 装机参数（alcid=68 amfi=0x80 ipc_control_port_options=0 -xcpm_ipi -vi2c-force-polling + 保留 -v debug=0x100）、NVRAM Delete 对齐、LauncherOption→Disabled。config sha256 06fefc0f…，ocvalidate 0 issues。判据：GUI=装机；走出无 GUI=下轮启用 IntelXe 验显示；原点冻结=下轮换 440 DSDT 整体试。详见 rounds/round-01-update-5.md 第 14 节
  - 第 14 次结果（突破）：系统活了——用户态 launchd/WindowServer/BlueTool/storagekitd 全部跑起来，输出十倍，USB 键盘背光亮（XHCI 回滚生效）；但无显示驱动认领面板（generic driver 未接管），屏幕停在 verbose 控制台。冻结点（4-13 次）已被 14 轮配置清除，单变量归因留待装机后复盘
  - 第 15 次：启用 IntelXe.kext v0.1.7（440 仓库，IntelXe-MTL 含 7D55）+ boot-args -intelxe_allow_mtl intelxefb_hidpi=1 -intelxe_nogsc。config sha256 967a87e3… 已同步 U 盘。判据：GUI=装机；新冻结点=二分 intelxe 参数；仍无 GUI=试 intelxe-held-display=fb / 补 IntelXeFB
  - 第 15 次结果：IntelXe 注入后面板未点亮，用户态照跑、无新冻结；无内核日志无法定性。注：USB 键盘背光可能只是端口供电，Caps Lock 灯判据作废
  - 第 16 次：boot-args 加 -s（单用户）拿内核日志；diag16.sh 写入 U 盘（dmesg/kextstat/ioreg/nvram → diag16/）。config sha256 a227366e… 已同步。IntelXeFB.kext（0.1.7，MTL 含 7D55，仅依赖 Apple kext）已备好待第 17 轮。判据：打字回显=输入栈活；日志定性 IntelXe/USB
  - 第 16 次结果：-s 被 Recovery 忽略（照常走完用户态），拿不到 shell；diag16.sh 留在 U 盘装机后用
  - 第 17 次：注入 IntelXeFB.kext（440 GPU_and_Sleep 0.1.7，不依赖 IntelXe，IOPCIDevice 匹配 7D55，adopt-only GOP 模式发布 IOFramebuffer）+ 移除 -s。config sha256 ebd4f3e3… 已同步。判据：GUI=装机；外接屏有画面内屏无=做面板路由；无画面=拍中段+结尾
  - 第 17 次结果：仍无 GUI；中段照片证实 USB 枚举+DriverKit HID 栈是活的（AppleUSBHostCompositeDevice config 1，AppleUserHIDDrivers spawned），IntelSSTDMIC loaded
  - 第 18 次：八函数假说——iGPU 呈现为 00:02.0-7 共 8 个 VGA function，对 1-7 注入 name=unused + class-code=FFFFFFFF 只留 00:02.0。config sha256 c678f787…。验证：录开机视频找 IntelXeFB: 行；外接屏测试仍有效
  - 第 18 次结果（视频逐帧+OCR+拼接分析）：boot-args ✓、18 CPU ✓、SSDT 全载（2 张失败：GPRW/SadtEC，AE_ALREADY_EXISTS，装机后修）；USB/HID/触控板全活；IntelXe 注入但 MTL 解锁路径报 not-possible/unsigned（缺 NMX Metal 插件）疑似自弃；IntelXeFB attach 行未能判读
  - 第 19 次：IntelXe.kext 停用（保留文件），IntelXeFB.kext 单独扛显示（adopt-only GOP）。config sha256 d6d0febc…（U 盘写入时被拔出，待插回重同步）。判据：GUI=装机；无 GUI=下轮注入 NMXAccel/NMXAGDC 或读 IntelXeFB 二进制
  - 第 19 次结果（1080p 视频全窗口 OCR）：IntelXeFB 注入成功但内核阶段零输出=没 attach；它 waitForMatchingService 等 IntelXe 服务（运行时依赖：显示中断+电源事件经 IntelXe.kext）。纠错：IntelXe 的 untested-hardware 消息是警告非放弃，第 19 轮停用是误判；IntelXe 内嵌文档：默认固件帧缓冲出桌面（IntelXeHeldDisplay），intelxe-held-display=fb=改由 IntelXeFB 显示
  - 第 20 次：恢复 IntelXe+IntelXeFB 双开 + boot-args intelxe-held-display=fb intelxe_helddisplay=1（文档路径）。config sha256 0edce314… 已同步。判据：GUI=装机；无 GUI=下轮注入 NMXAccel/NMXAGDC 或查引擎初始化卡点
- [ ] Round 2：XeGfx 构建（125H fork 0.0.61）
- [ ] Round 3：HP 适配 + stages
