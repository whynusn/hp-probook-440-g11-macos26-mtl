# Round 1 — 从 U 盘启动 OpenCore，安装 macOS 26 Tahoe

U 盘（KINGSTON，64G，FAT32）现在有：
- `EFI/` — **最小 EFI**：OpenCore 1.0.8 DEBUG（DBG-108-2026-09-23，带完整文件日志）+ HP ProBook 460 G11 配置（MacBookPro16,2 SMBIOS、SIP 0x0a43、SSDT-PLUG-ALT/SSDT-USBX/SSDT-PNLF、DMAR drop、**APIC-HP-8C84.aml 替换 OEM MADT**、**DSDT.aml 替换 OEM DSDT（第 4 次新增）**）
  - 只含 6 个 kext：Lilu 1.7.2、VirtualSMC 1.3.8（SDK 26.5）、NVMeFix 1.1.3、UEFIGraphicsFB（第 4 次起禁用）、VoodooPS2Controller（仅键盘）、RealtekRTL8111 3.0.0
  - boot-args：`-v keepsyms=1 debug=0x100 xegfx.nvram_trace=0 ps2kbdonly=1`
- `com.apple.recovery.boot/` — **macOS 26.7 Tahoe Recovery**（BaseSystem.dmg 960,530,321 字节，chunklist 校验通过）
- `XEGFX-EXCHANGE/` — 日志交换目录（macOS 侧脚本写这里）

## 第 4 次尝试改了什么（2026-12-26）

第 3 次进内核后卡在 `VirtualSMC efend` 之后，屏幕上有大量 ACPI 报错（`[PCHA]`/`[PCHS]`/`[U4SE] Namespace lookup failure, AE_NOT_FOUND`、`Method parse/execution failed [\_SB_]`、`Invalid handle ... [Not a Descriptor]`）。根因已确认：

- **Apple 的 ACPICA（20160930）在加载 DSDT 的命名空间阶段就失败了**：OEM DSDT 里有 5 个顶层 `Scope` 指向只在模块级 `If` 里才创建的设备（`Scope (_SB.PC00.HDAS)` ×2、`Scope (_SB.PC00.I2C1)` ×1、`Scope (_SB.PC00.I2C0)` ×2，这些设备在 `If ((PCHS != 0x04))` 里）。macOS 的 ACPICA 把模块级 `If` 里的设备声明推迟到第二阶段，于是第一阶段解析这些 `Scope` 时找不到目标 → 整张 DSDT 表加载失败、命名空间被丢弃 → 之后所有 `PCHS`/`PCHA`/`U4SE`（GNVS/PNVA 字段）查找全部 `AE_NOT_FOUND`，`PC00.XHCI`/`XDCI`/`RPxx` 等设备也都不存在 → 内核在 PCI/USB 初始化前卡死。
- 同款 CPU 的 HP ProBook 440 G11（macOS 26.7.4 实测可用）正是用**替换 DSDT** 解决的，它的 DSDT 打了这些补丁：把上述 5 个前向 `Scope` 包进 `If (One)`（推迟到第二阶段）、去掉 `If ((PCHS != 0x04))` 外壳、`PC00._CRS` 用静态值 `0x04000000` 并删掉 `If (^MC.xxx)`、`PC00.XHCI` 的 5 个 `If ((DVID == 0xFFFF))` 改成 `If (Zero)`、`PU2C=10`/`PU3C=2`、`IM00..IM05=One`、`OSYS=0x07E5`。

**本次改动**（`EFI/OC/ACPI/DSDT.aml`，350001 字节，OEM ID `HPQOEM`、Table ID `8C84    `，用 iasl 20260408 重新编译）：

1. 用 OEM DSDT 反编译后打上上述补丁（脚本 `~/src/hp-xegfx/scripts/fix-dsdt-dsl.py` + ThinkBook 的 `make-acpi-tables.ps1` 的 C1/C2/C3/C5/C6/C7/C8/C9），并修掉 iasl 反编译器的 EC00 `Switch` 语法 bug、把 `^^PC00.LPCB.EC0.xxx` 改成绝对路径、给前向引用补 `External`。
2. 因为 C3 已把 `If ((PCHS != 0x04))` 去掉，`HDAS`/`I2C0`/`I2C1` 变成无条件创建，所以 5 个前向 `Scope` 的 `If (One)` 外壳也去掉了（这样 `TPL0`/`TPD0` 在第一阶段就创建，OEM SSDT-25 `INTTPL` 能正常加载）。
3. `ACPI > Add` 增加 `DSDT.aml`（OpenCore 对 DSDT 表做替换，不修改固件）。
4. `ACPI > Delete` 增加 OEM `PLT_RTD3`（126806 字节）和 `HP_XHC_P`（1855 字节）：它们顶层 `Scope` 进 `XHCI.RHUB.HS01..`（模块级代码里才创建的端口），加载会失败；440 G11 的可用配置同样丢弃这两张表。
5. 禁用 `UEFIGraphicsFB.kext`（440 G11 在 Tahoe 上也禁用它；启动阶段用 OpenCore 的帧缓冲显示 verbose 文本）。

**验证**：重新编译后的 DSDT 反编译回来对比，353 个 Device、1931 个 Method 与 OEM 完全一致；`ocvalidate` 通过（No issues found）。

## 第 3 次尝试改了什么（2026-12-26）

前两次都卡在 `#[EB|LOG:EXITBS:START]` 之后、内核一行 verbose 都没有。根因已确认：

- **`OS.dmg.root_hash` 的 `Err(0xE)` 是无害的**：Recovery 镜像本来就没有这个文件（1401 作者原话），不是卡住的原因。
- **真正原因：OEM MADT（APIC 表）只有 x2APIC（type 9）条目**。HP ProBook 460 G11 的 APIC 表 856 字节、48 条全是 type 9（18 个启用，BSP APIC ID = 0x20 = 32）。XNU 只统计 type 0（Processor Local APIC）条目（`acpi_count_enabled_logical_processors`），于是认为 0 个 CPU，在控制台初始化之前就死了 → EXITBS:START 后静默卡死。同款 CPU 的 Legion 5 15IAX10（watchthelight）和 HP ProBook 440 G11（同 125H、macOS 26.7.4）都是这个原因，修法一致。
- **修法**：ACPI > Delete 删掉 OEM APIC（OemTableId `8C84    `，856 字节），ACPI > Add 加入 `APIC-HP-8C84.aml`（466 字节，48 条 type 0：ProcessorId 0 = BSP APIC 0x20，1 = 0x21，2..7 = 0x10/0x11/0x18/0x19/0x28/0x29，8..15 = 0x0/0x2/0x4/0x6/0x8/0xa/0xc/0xe，16..17 = 0x40/0x42，其余 30 条禁用 APIC 0xFF；IOAPIC/ISO 原样复制；Local APIC NMI flags 0x0005 LINT1）。生成脚本：`scripts/make-madt.py`。
- OpenCore 换成 DEBUG 版（Target=0x43 已含文件日志），下次启动会写完整 `opencore-*.txt`（含 `OCA: Detected table APIC`、kext 注入、`OCABC: MMIO devirt` 等）。

## 步骤

1. **重启，从 U 盘启动**：开机按 F9（HP Boot Menu）→ 选 `UEFI: Kingston ...`。
2. **OpenCore 菜单**：选 **`KINGSTON (external) (dmg)`**（带 `(dmg)` 的才是 Recovery；第 1 项 `KINGSTON (external)` 是 U 盘卷本身，不要选）。
3. **看 verbose 输出**：正常 1–3 分钟进 Recovery。如果卡住/panic/黑屏，**拍下最后几行屏幕**发我。
4. **磁盘工具**：Recovery 里选 Disk Utility → 左侧找到那个 **150G 的未命名分区**（`disk0s5`，Apple APFS）→ Erase：Name `macOS`，Format `APFS`，Scheme `GUID Partition Map`。**不要动 Windows（300G NTFS）和 CachyOS（502.9G）分区。**
5. **安装 macOS**：关掉 Disk Utility → Install macOS Tahoe → 选 `macOS` 磁盘 → 安装。需要联网（Wi-Fi 或插网线；最小 EFI 里暂时没有 AirportItlwm，优先插网线走 RealtekRTL8111；如果网线也不行，告诉我，我再把 Wi-Fi kext 加回来）。
6. **首次进入桌面**：完成设置助理（国家/语言/账号；Apple ID 先跳过）。进入桌面后打开 Terminal，运行：
   ```bash
   bash /Volumes/KINGSTON/XEGFX-EXCHANGE/round-01-collect.sh
   ```
   它会把系统信息写到 `XEGFX-EXCHANGE/round-01-<时间>/`。
7. **回到 CachyOS**：关机，拔掉 U 盘（或开机按 F9 选 cachyos），启动 CachyOS，告诉我“装好了”。我会从 U 盘读取日志，进入 Round 2（构建 XeGfx 栈）。

## 如果 Recovery 进不去

- 拍下屏幕最后几行（verbose 日志）。
- 常见问题：卡 `[EB|#LOG:EXITBS_PAD]` → Booter quirks；卡 `apfs` 或 `still waiting for root device` → 磁盘/USB；panic → 记下 panic 行。
- 回到 CachyOS 后把照片/文字发我，我改 config 再试。

## 备注

- 这个 EFI 里暂时**没有 XeGfx**，先用 OpenCore 的帧缓冲把系统装起来；XeGfx 0.61 在 Round 2 从 125H fork 构建后再装。
- AMFIPass / NMTrust 在 Round 2 构建。
- 第 1 次失败原因：U 盘里的 Recovery 实际是 macOS 15.4（kernel 24.4），而 kext 的 MinKernel 是 25.x，Lilu/VirtualSMC/UEFIGraphicsFB/VoodooPS2 全被跳过，所以卡死。已换 macOS 26.7 Recovery 并清空 kext 的 Min/Max。
- 第 2 次失败原因：OEM MADT 全是 x2APIC 条目，XNU 数不到 CPU（见上）。
- 第 3 次失败原因：OEM DSDT 因前向 `Scope` 加载失败，命名空间被丢弃（见上）。
