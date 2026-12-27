# Round 1 — 第 5 次启动改了什么（2026-12-26）

## 第 4 次启动复盘（照片 + opencore-2026-12-25-173609.txt）

好消息：流程比第 3 次走得更远 —— PCI 配置完成（bridges 3, devices 20）、NVMe 初始化成功
（`Successfully initialized NVMe drive 0x10000032F`）、APFS 模块加载（v2811.160.7）、
`ApplePS2Controller` 注册成功。这说明 CPU config、NVMe、APFS、PS2 都不再是阻塞点。

屏幕停在：
```
ACPI Error: Method parse/execution failed [\_SB.PC00.LPCB.EC0._Q09], AE_BAD_PARAMETER
```
之前还有 `_REG`/`ECRI`/`ITLB` 的同类错误（EmbeddedControl 区域 handler 返回
AE_BAD_PARAMETER）。

### 结论 1：`[_SB_.PC00] Namespace lookup failure` 不是我们弄坏的

对比三方 DSDT（OEM 8C84、我们补丁后的 DSDT-fixed、440 G11 的 DSDT）：
`Device (PC00)` 体内的 `Scope (\_SB.PC00)`（内含 AR00/PD00 _PRT 包装方法）在
**OEM 原版就存在**，440 G11 也有同样代码，且 440 能进安装器。OpenCore 日志确认加载的
SSDT 只有 PLUG-ALT/USBX/PNLF 三张小表，都不引用 PC00。
→ 这是 XNU ACPI（ACPICA 20160930）解释这段 OEM 代码时的已知噪音，忽略。

同理：`\_GPE` 两条 Warning、`Executed 52 blocks`、`sleep states S4 S5` 均为正常噪音。

### 结论 2：EC 报错的根因 = 没有 EC 驱动认领 EmbeddedControl 区域

macOS 只有在存在 EC 驱动（AppleACPIEC / 按 `_HID` 匹配）时才会为 EmbeddedControl
区域安装 handler。HP 的真 EC 是 `PNP0C09`，macOS 不认。没有 handler 时，任何 EC 字段
访问（_REG 里的 ECRI、ITLB 的 BFC/LB1/LB2、_Q09 的 BDC/BDV）都会返回 AE_BAD_PARAMETER
——与日志完全吻合。

**440 G11 的 InstallOnly config 里有 `SSDT-EC-USBX-LAPTOP.aml`**：在
`\_SB.PC00.LPCB` 下造一个 `_HID=ACID0001` 的假 EC 设备 + `\_SB.USBX` 的 USB 供电
_DSM。假 EC 让 macOS 加载 EC 栈并接管区域 handler，此后 OEM EC 代码才能真正执行。
我们的最小 EFI 之前没有它 —— 这就是与 440 唯一关键的 ACPI 差异。

注：EC 查询失败本身一般不至于挂死内核线程（方法报错即返回），第 4 次最后停住更可能是
流程继续走到下一个无驱动设备后没有可打印输出（无 GPU 驱动属预期）。EC handler 修复
属于"正确性 + 消音 + 电池/亮度前置条件"，无论是否是卡死直接原因都该补。

### 第 5 次启动改动清单

1. **新增 `SSDT-EC-USBX-LAPTOP.aml`**（原样取自 440 G11 repo，305 字节，RAPID/SsdtEC）
   → `ACPI > Add` 第 6 项。
2. **NVRAM 补齐**：`prev-lang:kbd = zh-Hans:252`（中文键盘布局）、`run-efi-updater = No`。
3. config.plist 备份为 `config.plist.bak-before-ec`；ocvalidate 1.0.8 通过，0 issues。
4. efi-min、efi、U 盘 KINGSTON 三处已同步（config sha256 a962d33c…）。

### 预期与验证点（第 5 次启动）

- 启动后 `_Q09`/`ITLB`/`ECRI`/`_REG` 的 AE_BAD_PARAMETER 应消失（或大幅减少）。
- 仍停在文本末行 ≠ 失败：只要比第 4 次多走（或 EC 报错消失），就是进展。
  最终要等 XeGfx 驱动（Round 2）才能看到 GUI。
- 若出现新的 panic 或断点，拍最后几屏照片即可。

### 启动步骤（同第 4 次）

重启 → F9 选 UEFI Kingston → 选 `KINGSTON (external) (dmg)` → 等待 verbose 输出停止后拍最后几屏。

---

## 第 5 次结果（2026-12-26 凌晨）与第 6 次改动

第 5 次启动照片确认：OpenCore 日志 `opencore-2026-12-25-181206.txt` 显示 SSDT-EC-USBX-LAPTOP（305 字节 SsdtEC）已注入、`prev-lang:kbd` 写入成功。屏幕输出与第 4 次几乎相同：仍停在 `ApplePS2Controller: Notification consumer published: ApplePS2Keyboard`（这次 `_Q09` 报错没再出现），`_REG`/`ECRI`/`ITLB` 的 `AE_BAD_PARAMETER` 依旧。

### 关键发现：失败的是“所有 >1 字节的 EC 字段访问”

把报错逐条对到 DSDT：

- `ECRI()` 里 `CRZN = One`、`PHTP = 0x63` 是 **1 字节写** → 成功（没有报错行）
- `ITLB()` 里读 `BFC`（offset 0x8C，**16 位**）→ 失败，日志 `[ITLB] #002D: BFC`
- `_Q09()` 里读 `BDC`（offset 0x88，**16 位**）→ 失败（第 4 次），`ODVA = (BDC * BDV) / ...`

结论：AppleACPIEC 的 EmbeddedControl handler 只接受 1 字节访问，>1 字节直接返回 `AE_BAD_PARAMETER`（XNU 的 ACPI 对 EC 区域不做逐字节拆分）。440 G11 的 InstallOnly 里 **`ECEnabler.kext` Enabled=True** 就是补这个的（com.1Revenger1.ECEnabler 1.0.6，让 AppleACPIEC 支持多字节字段读写）。我们上一轮加的假 EC SSDT 没错但不是关键，EC handler 其实一直在（挂在真 PNP0C09 上）。

### 第 6 次改动（已完成并写入 U 盘）

1. 新增 `ECEnabler.kext`（440 repo 原版，1.0.6）→ `Kernel > Add`，放在 VirtualSMC 之后。
2. UEFI Quirks 对齐 440：`UnblockFsConnect=True`、`EnableVectorAcceleration=True`。
3. ocvalidate 1.0.8 通过（0 issues）；改前备份 `config.plist.bak-before-ecenabler`。
4. efi-min / efi / U 盘已同步，config sha256 `cc2c48e6…` 一致。

### 第 6 次预期

- `ITLB`/`ECRI`/`_REG` 的 `AE_BAD_PARAMETER`（BFC/LB1/LB2）应消失；`_Q09` 若触发也不应再报 `BDC`。
- 若 EC 修好后内核继续走，应该能看到更多设备启动行（USB/XHC 等），最终 AppleEFIFramebuffer/UEFIGraphicsFB 接管显示 → Recovery GUI（440 的 README 证实：装机 EFI 也禁用 IntelXe/UEFIGraphicsFB，GUI 走的是系统自带的 GOP 后备路径）。
- 若仍停在 ApplePS2Controller 行，下一个排查对象是 USB(XHC)/RTL8111/PS2 逐个禁用二分。

### 启动步骤（不变）

重启 → F9 选 UEFI Kingston → 选 `KINGSTON (external) (dmg)` → 输出停住后拍最后几屏照片带回。

---

## 第 6 次结果（ECEnabler 已注入但未生效）与第 7 次改动

第 6 次日志 `opencore-2026-12-25-182241.txt`：`Prelinked injection ECEnabler.kext v1.0.6 - Success`，注入成功。但屏幕上 ITLB 的 `BFC`（16 位读）**仍然**报 `AE_BAD_PARAMETER`，卡住位置不变（ApplePS2Controller 发布后）。

### 重新评估：EC 报错可能本来就不是卡死原因

- ECEnabler 的机制（从二进制符号确认）：用 Lilu 挂钩 `AppleACPIEC::ecSpaceHandler`，把多字节访问拆成逐字节。它注入成功、Lilu 1.7.2 也在，理论上应生效；仍未生效这一点存疑，但更重要的是——
- **440 G11 的 README 硬件表里没有"电池"这一行**。也就是说 440 上电池状态可能本来就不工作，ECEnabler 只是"顺手带上"；440 的装机启动很可能同样打印这批 EC `AE_BAD_PARAMETER` 噪音，然后照样进安装器。
- 结论：**EC 报错 ≈ 非致命噪音**（和 `[_SB_.PC00]` 噪音同类）。真正的问题是 ApplePS2Controller 发布后屏幕静止。

### 两个候选解释（第 7 次验证第一个）

1. **启动其实已完成，系统在等显示**：没有任何帧缓冲驱动时 WindowServer 无法启动 → Recovery GUI 永远不出现，屏幕冻结在最后几行文本。支持点：ACPI/PCI/NVMe/APFS 全部完成，该做的都做了。
2. 某个 kext 的 start() 真卡死（VoodooPS2Controller 等 i8042 中断 / RealtekRTL8111 等 PHY）。下一轮用禁用法二分。

### 第 7 次改动（已完成并写入 U 盘）

1. **启用 `UEFIGraphicsFB.kext`**（GOP 帧缓冲驱动，ThinkBook 07Y 参考 EFI 里就是启用状态；440 装机版禁用它是为了防首次向导卡死，但我们的现状是"没显示"，值得一试）。
2. 其余不动（ECEnabler 保留，无害）。
3. ocvalidate 通过；U 盘与本地 config sha256 `8174bd08…` 一致。

### 第 7 次启动时的两个零成本判据

- 在屏幕停住处**连按几次 Caps Lock**：指示灯若能切换 → 系统活着、只是在等显示（解释 1 成立，UEFIGraphicsFB 应该能让 GUI 出来）；灯无反应 → 真挂死（解释 2，下轮禁用 RealtekRTL8111 二分）。
- 多等 2–3 分钟再拍最后几屏，看是否出现新行或 GUI。

---

## 第 7 次结果（Caps Lock 无反应 → 指向 PS2/EC 路径）与第 8 次改动

第 7 次：UEFIGraphicsFB 已启用，但屏幕仍停在 ApplePS2Controller 发布行，**Caps Lock 灯无反应**。
判定：不是"活着在等显示"——键盘驱动没起来，或系统真挂死。结合卡点紧贴 ApplePS2Controller
发布之后，最大嫌疑收窄到 **PS2/i8042 路径本身**，而 HP 的 i8042 由 EC 固件代理——
于是把两条线索接上了：

**核心推断（第 8 次要验证的）**：AppleACPIEC 在 `_REG` 时对 EC 的事务失败
（16 位字段读取 AE_BAD_PARAMETER），**失败发生在事务中间**——EC 固件还在等主机读
剩余数据字节，接口被卡在半完成状态 → EC 命令接口被锁死 → 共享同一接口的 i8042/PS2
键盘死掉 → ApplePS2Keyboard::start 永久等待 → 整机静止、Caps Lock 无反应。
440 G11 之所以能过，大概率是它的 ECEnabler 真的生效了（多字节读被拆成单字节，
不会留下半完成事务）。我们这边 ECEnabler 注入成功却没生效，原因待查。

### 第 8 次改动：装机阶段把 EC0 藏起来（单变量）

`scripts/patch-dsdt-hide-ec.py`：把 OEM `Device (EC0)` 的 `_STA` 改名 `XSTA`，
新 `_STA` 在 Darwin 下返回 0（其他系统保持原值）。效果：
- macOS 下 AppleACPIEC 不再挂到 EC0 → 没有任何 ACPI 层 EC 访问 → 不会再产生
  半完成事务，EC 不会再被卡死 → i8042/PS2 恢复正常；
- `_REG`/`ECRI`/`ITLB` 的 AE_BAD_PARAMETER 应**完全消失**（没有 handler 就没有 _REG）；
- 代价：装机阶段电池/热区 EC 功能关闭（Recovery 不需要）；
- 之前的假 EC（ACID0001）保留，无 _CRS/_GPE，AppleACPIEC 挂上去也不会碰真 EC。
- DSDT 350029 字节（+28），sha256 `209f4d07…`，已同步 efi-min / efi / U 盘。
- 完整重建管线 build-dsdt.sh 暂时报错（ps1 阶段），本轮直接在既有 DSDT-fixed.dsl 上打补丁重编译，产物已验证（反编译确认 XSTA+_STA 就位）；管线修复下轮处理。

### 第 8 次判据

- 若屏幕走出 ApplePS2Controller（出现新行/黑屏转 GUI）且 **Caps Lock 灯能亮** → 推断成立，
  安装可继续（装完系统后再解决 EC 多字节访问，恢复电池）。
- 若仍冻在同一行 → EC 无辜，下轮禁用 VoodooPS2Controller 二分 + 换 Lilu DEBUG 看
  ECEnabler 挂钩为什么没生效。
- 判据照旧：Caps Lock 连按、多等 2–3 分钟、拍最后几屏。

---

## 第 8 次结果（两个关键事实）与第 9 次改动

第 8 次（EC0 隐藏版）用户照片+描述：
- **EC 噪音完全消失**——屏幕上不再有任何 `_REG`/`ECRI`/`ITLB`/EmbeddedControl 报错，
  隐藏补丁在 ACPI 层面生效（没有任何驱动再碰 EC）。
- **冻结点一字未变**：仍停在 `ApplePS2Controller: Notification consumer published:
  ApplePS2Keyboard`，Caps Lock 无反应。
- OpenCore 菜单阶段 Caps Lock 灯正常（固件层），进内核后死。

**结论：EC 的 ACPI 访问不是卡死原因**（"EC 半完成事务卡死 i8042"理论被否定——
把 ACPI EC 访问完全清零后冻结依旧）。PS2 栈本身成为头号嫌疑：

我们的 `VoodooPS2Controller.kext` 是 **ThinkBook 项目的定制构建（2.3.7，
macOS 15 时代）**，而 440 G11 用的是 **官方 2.3.8**、在 Tahoe 26.7.4 实测可装可跑。
第 9 次把它换成 440 的 2.3.8 构建（parent + VoodooPS2Keyboard 插件，同 440 配置形态）。
已更新 efi-min / efi 本地；U 盘当时被拔出，待插回后同步。

### 第 9 次判据

- 走出 PS2 两行且 Caps Lock 灯亮 → 定制构建问题，修复完成。
- 走出但键盘仍死 → 系统活、PS2 硬件路径问题 → 用 USB 键盘继续装机，PS2 装后再查。
- 仍冻在同一行 → 2.3.8 也卡 → 下轮整体禁用 VoodooPS2Controller 二分（需 USB 键盘）。
- 附加判据：冻结 3 分钟后**短按一次电源键**——若正常关机 = 系统活着只是无显示/无键盘；
  若无反应 = 内核真挂死。

---

## 第 9 次结果与第 10 次改动（二分开始）

第 9 次：官方 VoodooPS2Controller 2.3.8（440 的 Tahoe 实测构建）注入成功，冻结点
依旧在 ApplePS2Controller 发布两行。用户现场观察（重要）：
- USB 鼠标**有电**（灯亮）但无输入；
- 内置键盘**背光亮**（说明 EC 固件本体活着）但按键无反应；
- 外接 USB 键盘无输入；
- Caps Lock 灯无反应。

**结论：换 PS2 构建无效 → 不是 kext 构建问题**。剩下两种可能：
A. PS2/i8042 与本机 EC 的交互问题（两个构建行为相同）；
B. 卡点根本不在 PS2——PS2 两行只是"最后被打印的行"，真正的阻塞在其后的某个
   驱动（RTL8111 / XHC USB 栈 / 其他）。

### 第 10 次：二分（禁用 VoodooPS2Controller + RealtekRTL8111）

两个都禁（此时键盘本来就没法用，没有损失）。config sha256 `6b4fe781…` 已同步 U 盘。
- 若走出 PS2 行（出现 USB 等新行、甚至 GUI，且 USB 键盘可能开始工作）→ 两者之一是
  阻塞源，下轮只恢复其中一个来定位；
- 若仍冻结（最后几行会变——PS2 行消失）→ 两者都无辜，下轮从 USB/XHC 方向查
  （440 装机版带 USBToolBox+UTBMap，我们没有）。
- 判据照旧：短按电源键测死活、拍最后几屏。**这次屏幕上不会再有 ApplePS2Controller 行，
  这是正常的。**

---

## 第 10 次结果与第 11 次改动（向 440 InstallOnly 对齐）

第 10 次（PS2+RTL8111 都禁用）：**仍然冻结**，最后几行变成
`apfs_module_start:3750` → `ktrlage_register_subsystem_strings`（ApplePS2Controller
行当然没了）。外设表现与上一轮相同（USB 鼠标有电无输入等）。

**结论：卡点不在 PS2 也不在 RTL8111**。结合前 9 次，以下全部排除：
PS2 kext（两种构建+禁用）、RTL8111（开/关）、EC ACPI 访问（有/无）、
UEFIGraphicsFB（开/关）、ECEnabler（有/无）、假 EC SSDT。
每次都冻结 → 剩下共同变量：Lilu/NVMeFix/VirtualSMC（三者早期已正常启动）、
我们的 ACPI 表（DSDT-fixed/APIC/PLUG-ALT/USBX/PNLF/假EC）、config 差异、
或 macOS 自带驱动在本机某个设备上挂起（USB XHC / 音频 HDEF / 其他）。

### 第 11 次：把 440 InstallOnly 缺的 kext 补齐（对齐已验证配置）

从 440 repo 取来并启用（全部 Enabled）：
- `USBToolBox.kext` + `UTBMap.kext`（MTL USB 端口映射——440 的 UTBMap 1.3 带
  'XHCI-MTL-PCH'/'TXHC-MTL-TB' personality）
- `SimpleHDA.kext`（cn.laobamac.SimpleHDA 1.0.3，替代原生 AppleHDA 控制器路径）
- `AppleALC.kext` 1.9.x
- `RestrictEvents.kext`
- `SMCBatteryManager/SMCProcessor/SMCSuperIO`（VirtualSMC 插件）
- 同时恢复启用 VoodooPS2Controller（parent+Keyboard）与 RealtekRTL8111（440 形态）

ocvalidate 通过；U 盘 config sha256 `9a73d961…`。

### 第 11 次判据

- 若走出 ktrlage 之后（新行/GUI/输入恢复）→ 缺的组件里某个就是阻塞源（最大嫌疑：
  SimpleHDA 挡住原生 AppleHDAController 挂起、或 UTBMap 的 USB 端口映射），
  装机可以继续，之后需要再二分归因；
- 若仍冻在同一行 → kext 集合无关，下轮转向 ACPI/DSDT 差异（对比 440 的 DSDT 补丁集：
  他们没有打 XHCI DVID 跳过补丁、保留了 PCHA/PCHS 条件分支）或逐设备隐藏测试
  （XHC/HDEF/I2C）。

---

## 第 11 次结果（重大突破）与第 12 次改动

第 11 次（440 对齐包）屏幕输出**首次越过了旧卡点**：
```
ApplePS2Controller: Notification consumer published: ApplePS2Controller
ApplePS2Controller: Notification consumer published: ApplePS2Keyboard
USBToolBox: XHC: waitForMatchingService failed or timed out, will try different method
USBToolBox: XHC: waitForMatchingService failed or timed out, will try different method
USBToolBox: XHC: Failed to obtain via matching in probe, will try during start
USBToolBox: XHC: Failed to obtain via matching in probe, will try during start
```
之前还有 AppleALC（"no layout-id"——没设 alcid，正常）和 SMCSuperIO（SuperIO 检测失败，正常）。
外设仍无输入。

### 归因与发现

1. **旧卡点（ApplePS2Controller 发布后冻结）已被 440 对齐包突破**。最大功臣嫌疑：
   `SimpleHDA`（+ AppleALC）接管了音频控制器——原生 AppleHDA 路径对本机音频
   (8086:7E28) 的处理就是此前 10 次全冻的头号原因（440 的 config 在 00:1f.3 上注入
   device-id=51C8 正是为了让音频栈匹配，详见下条）。
2. **发现音频 spoof**：440 的 DeviceProperties 里有
   `PciRoot(0x0)/Pci(0x1F,0x3) → device-id = 0x51C8`（他们的 HDEF 也是 MTL 的 7E28，
   spoof 成 macOS 认识的 51C8）。我们缺这个。
3. **发现 USB 无驱动的原因**：查了 Tahoe 的 AppleUSBXHCIPCI IOPCIPrimaryMatch 表
   （5T33Z0 整理），Intel 原生匹配只到 CNL/ICL/SPT/TR 等——**没有 MTL 的 7E7D/7EC0**！
   本机两个 xHCI（00:14.0=7E7D PCH、00:0d.0=7EC0 USB4）都没有 AppleUSBXHCIPCI
   驱动 → USBToolBox 匹配失败 ×2 → USB 全死。这也解释了 USB 鼠标"有电没反应"。
   USBToolBox 的这几行本身不是致命错误（作者确认有 1 秒超时+通知兜底），但驱动缺失
   会让 USB 永远不可用。

### 第 12 次改动（已完成写入 U 盘）

1. 新增 `XHCI-unsupported.kext`（daliansky/OS-X-USB-Inject-All v0.9.2，其 800-series
   personality 已包含 `0x7ec08086`+`0x7e7d8086` → 映射到 AppleUSBXHCISPT 类）
   → USB 驱动将真正挂上。
2. DeviceProperties 注入音频 `device-id=51C8`（与 440 完全一致）。
3. ocvalidate 通过；U 盘 config sha256 `e18709cf…`。

### 第 12 次判据

- 若继续往下走（USB 设备枚举行 / GUI / USB 键鼠开始工作）→ 路径打通，进入装机流程；
- 若仍冻 → 新卡点在 USBToolBox 消息之后，下一轮把 USBToolBox+UTBMap 禁用做隔离，
  或检查 XHC 驱动 attach 后的行为。

---

## 第 12 次结果与第 13 次改动（隔离 USB 栈）

第 12 次（XHCI-unsupported + 音频 spoof 已加）：屏幕与第 11 次完全一样——仍冻在
USBToolBox 的 4 行消息之后，外设无反应。

排查确认的事实（读了 USBToolBox 源码）：
- USBToolBox 的等待是**有界**的（默认 1 秒 + 通知兜底），不会无限阻塞 → 卡点不在它；
- 那么冻在它"后面"的就是**下一个启动的驱动**——按设备表（lspci 全量核对）和
  "AppleUSBXHCIPCI 在 Tahoe 有 IOPCIClassMatch=0x0c0330 的兜底匹配"这一信息，
  最大嫌疑变成：**AppleUSBXHCIPCI 对本机 MTL xHCI（7E7D/7EC0，Tahoe 原生不支持）
  start() 挂起**——驱动匹配上了、start 里等一个永远不会就绪的状态 → 全机死锁。
  这也统一解释了第 4–12 次所有冻结点（冻结行永远=最后一个成功 start 的驱动）。

### 第 13 次改动：把 PCH xHCI (00:14.0) 从 macOS 藏起来（单变量）

- `scripts/patch-dsdt-hide-xhci.py`：给 `Device (XHCI)` 加 `_STA`，Darwin 下返回 0
  （其他系统保持可见）。DSDT 350055 字节（+26），efi-min / efi 已同步。
- USBToolBox/UTBMap/XHCI-unsupported 保留启用（USBToolBox 的消息继续当"进度标记"）。
- U 盘当时被拔出，待插回后同步 DSDT.aml（sha256 见下方记录）。

### 第 13 次判据

- 若走出（出现 GUI / 新行 / 系统活：Caps Lock 灯亮、短按电源键能软关机）→ XHC start
  挂起实锤，装机阶段就保持 XHC 隐藏（USB 后补），PS2 键盘应能用来操作安装器；
- 若仍冻在 ApplePS2Controller 两行 → XHC（至少 00:14）排除，下轮试
  ReleaseUsbOwnership=False 或隔离 00:0d (7EC0)。

---

## 第 14 次准备（重大调研突破 + 第二次 440 全面对齐）

### 调研突破：440 参考仓库的真实显卡栈

把 440 仓库拆到底后发现（此前只借了它的非显卡 kext，漏掉了核心）：

1. **440 G11 = 同款 CPU（Ultra 5 125H）+ 同款核显（8086:7D55）+ 同家族 HP ProBook**，
   其 README 明写已在 **macOS 26.7.4 Tahoe（25G429）长期稳定**，核显是
   **Metal 3 满血硬件加速 + H.264/HEVC/AV1/VP9 硬解 + 原生亮度**。
2. 它用的**不是 WTLIntelGfx/XeGfx**，而是 `IntelXe.kext`（致谢栏给出上游：
   **yusufklncc/intel-gpu-macos-driver**，Linux xe 驱动路线；440 作者在其上加了对
   MTL 集成核显 Xe_LPG 12.70 的适配，二进制 strings 里有
   "Xe_LPG integrated (12.70) ... boot with -intelxe_allow_mtl"）+ 定制 `IntelXeFB.kext`
   + `NMXAccel`/`NMXAGDC`/`NVMTLDriverLib`（NullMoth 系 Metal 插件，与 samwu07
   项目的 nvmtl 栈同源）+ `HybridPM`（Meteor Lake 0xAA HWP 调优）。
3. **装机期显示的秘密**：440 的 `EFI_InstallOnly`（装机专用 EFI）里
   `IntelXe.kext=False`、`UEFIGraphicsFB=False`、WhateverGreen=False——**完全没有任何
   显卡 kext**，安装器照样有画面。上游 README-INSTALL.md 点破机制：
   **macOS 自带 generic display driver 会用固件 GOP 帧缓冲显示安装器**
   （"the generic display driver that shows the installer"；B580 独显机器同样靠它
   完成无驱动安装）。装好后再由 SSDT/驱动接管。
   → 推论：我们第 11-13 次的"冻结"不是缺显示驱动（generic 路径本应工作），
   而是在 generic 显示驱动之前的某个环节真挂死；也可能 generic 驱动在我们机器上
   没机会运行。440 同芯片能走完，说明差异在我们的配置细节里。
4. **UEFIGraphicsFB 的 display 节点之谜可以放下了**：它需要 AppleACPIPlatformExpert
   下名为 display 的节点（_HID 式匹配），OEM DSDT 不提供，ThinkBook 07Y/samwu07
   项目的 issue #4（同款 7D55）也未解决——但装机期根本不需要它。Round 2 若走
   XeGfx 路线再回头处理；440 的 IntelXe 路线则是另一条已被同硬件验证的完整路线
   （Round 2 决策点，需用户拍板）。

### 第 14 次改动（已写入 efi-min，待同步 U 盘）

目标：把与 440 InstallOnly 的差异压缩到只剩"本机必需"。

1. **DSDT 回滚第 13 次实验**：从 `.bak-nohide-xhci` 重建（EC0 继续隐藏，
   XHCI ACPI 节点恢复可见）。350029 字节，sha256 `209f4d07…`。
   （隐藏 XHCI 让 USBToolBox 报 "Failed to get ACPI entry"，且剥夺了 xHCI 的
   ACPI 电源方法，纯有害。）
2. **Kernel>Add**：移除 `XHCI-unsupported`（440 不用，第 12 次也无效果）；
   `UEFIGraphicsFB` 改 False（对齐 440，本机从未 attach）；新增（全部取自 440 仓库）
   `IntelSSTDMIC`、`BrightnessKeys`、`VoodooI2C`（+VoodooInput/VoodooI2CServices/VoodooGPIO
   插件）、`VoodooI2CHID`。
3. **Kernel>Quirks**：`AppleXcpmExtraMsrs` → False（440 在同款 125H 上不需要）。
4. **Kernel>Emulate**：`Cpuid1Data` 换成 440 的 Comet Lake `0x000706E5`、
   掩码 `FFFFFFFF`（我们原来是 0x000A0655 + FFFFFF00，z790 上游对 macOS 26 另有
   EBX=0x80 变体；以 440 实测值为准）。
5. **boot-args** → `keepsyms=1 -v debug=0x100 alcid=68 amfi=0x80 ipc_control_port_options=0 -xcpm_ipi -vi2c-force-polling`
   （补齐 440 的 alcid/amfi/ipc/-xcpm_ipi/-vi2c-force-polling；保留 -v+debug 便于看进度；
   去掉 ps2kbdonly 与 xegfx.nvram_trace）。
6. **NVRAM>Delete** 对齐 440（每次启动强制清 boot-args/csr 等，配置唯一事实源）。
7. **ACPI**：+`SSDT-AWAC`（本机 DSDT 有 AWAC×2 + STAS 字段，补丁适用）、
   +`SSDT-XOSI`+`_OSI→XOSI` 重命名、+`SSDT-GPRW`+`GPRW→XPRW` 重命名（440i 原字节）。
8. **Misc/Boot**：`LauncherOption` → Disabled（U 盘阶段，防止改写启动项顺序；440
   装到内置盘才用 Full）。`Misc/Security`、`UEFI>APFS`（MinDate/MinVersion=-1）对齐 440。
9. **有意跳过**（记入差异清单）：Wi-Fi/BT 全家（ForbiddenItlwm/BlueToolFixup/
   BTLEAdvFixup/IntelBT 等，离线装机不需要，且 AirportItlwm 在 MTL 需要 07Y 的内核补丁）、
   `SSDT-TPD0`（8C83 触控板专用）、`SSDT-dGPU-Off`（460 无独显）、`SSDT-DEEPIDLE`
   +`DeepIdleInputWake`（8C84 DSDT 无 LPS0/LXEN）、7E28 AppleHDAController 内核补丁
   （MinKernel 24.x=Sequoia only，Tahoe 25.x 上惰性）、`RTLWireDriver`（用 RealtekRTL8111
   替代）、`IntelXe.kext`（本轮不启用，保持与 440 装机期一致）。
10. config sha256 `06fefc0f…`，ocvalidate 0 issues。

### 第 14 次判据

- **出现安装器 GUI** → Round 1 核心目标达成，直接装机（PS2 键盘/I2C 触控板应可用）；
- 走出 USBToolBox 行但无 GUI（出现 VoodooI2C/更多 kext 行后静止）→ 系统活着、
  generic 显示驱动没接管，下一轮启用 `IntelXe.kext`（440 日常 EFI 的显示提供者）验证；
- 仍冻在原位置 → 配置对齐仍不够，下一轮换 440 的 DSDT.aml 整体试（8C83 vs 8C84
  差异实验）或恢复 EC0 可见（对齐 440）。
- 现场判活补充：冻结后拔插 USB 鼠标看是否出新行（有行=系统活）；等满 5 分钟再拔电。

---

## 第 14 次结果（突破）与第 15 次改动

第 14 次结果（用户照片 + 口述）：**系统活了**。

- 启动一路走到用户态：launchd 系统级+用户级服务全在拉起
  （iconservices、distnoted、BlueTool/bluetoothd、storagekitd、DictionaryServiceHelper…），
  **WindowServer 已启动**（pid/77 uncorKing domain）。
- 输出量约为之前十倍；**USB 键盘背光点亮**（USB 栈恢复工作——第 13 轮回滚
  XHCI 隐藏的直接收益，印证 AppleUSBXHCISPT attach 后 USB 正常）。
- AppleKeyStore sal:7 ret:e00002c2/e00002f0 报错为 SEP 缺失的正常噪音；
  getActuatorReport 0xe00002c7 同为噪音。
- 但屏幕仍停在 verbose 控制台：**没有任何显示驱动认领面板**——
  macOS 的 generic display driver 在本机没有接管（对比：440 同配置装机时
  安装器有画面）。Caps Lock 灯不亮此时只说明输入事件无人处理，不是死机判据。

结论：冻结点（第 4–13 次的 ApplePS2Controller 后静止）已被第 14 轮配置清除。
归因暂记为组合拳（SimpleHDA+AppleALC 绕开 AppleHDA、Cpuid1Data/Quirks 对齐、
XHCI 隐藏回滚、移除 XHCI-unsupported），单变量归因留待装机完成后复盘。

第 15 次改动（单变量：显示驱动）：

1. 从 440 仓库提取 `IntelXe.kext` v0.1.7（io.github.yusufklncc.IntelXe，
   IntelXe-MTL personality 含 `0x7d558086`，OSBundleRequired=Root），Kernel>Add 启用
   （插在 VirtualSMC 之后）。440 日常 EFI 证明：仅此一个 kext、无 /L/E IntelXeFB 时
   桌面即有显示（驱动内置 framebuffer + held firmware framebuffer 机制）。
2. boot-args 追加 `-intelxe_allow_mtl intelxefb_hidpi=1 -intelxe_nogsc`
   （MTL Xe_LPG 12.70 解锁开关，二进制 strings 明示 "boot with -intelxe_allow_mtl"；
   surfvram/nmx/suspend 系列留待装好后随 GPU_and_Sleep 一起加）。
3. config sha256 `967a87e3…`，ocvalidate 0 issues，已同步 U 盘 + efi/ + 交换文件。

第 15 次判据：

1. 屏幕切 GUI（语言选择/安装器）→ 直接装机，USB 键盘预计可用；
2. 新冻结点（最后一行变样，可能在 GuC/引擎初始化）→ 拍照，下轮二分
   intelxe 相关参数；
3. 仍无 GUI 且用户态照跑 → 下轮试 `intelxe-held-display=fb` 或补 IntelXeFB.kext。

---

## 第 15 次结果与第 16 次（单用户诊断启动）

第 15 次结果（用户照片）：与第 14 次相同的用户态画面（launchd/BlueTool/storagekitd
照常），IntelXe 注入后面板仍未点亮，也无新冻结。结论：IntelXe 要么没 attach、
要么 attach 后静默放弃——**没有内核日志无法区分**。另注：USB 键盘"背光亮"可能
只代表端口供电，驱动 attach 与否仍未证实；Caps Lock 灯从来不是可靠判据。

第 16 次（打法改变：先拿日志再动手）：

1. boot-args 追加 `-s`（单用户模式）。启动停在 `root#` 文本 shell。
   config sha256 `a227366e…`，ocvalidate 0 issues，已同步 U 盘 + efi/。
2. `scripts/diag16.sh` 已写入 U 盘 XEGFX-EXCHANGE/：在 shell 里挂载 U 盘后运行，
   采集 dmesg / kextstat / ioreg(-l 及 -p IODeviceTree) / nvram / 过滤摘要 到
   `diag16/` 目录，直接带回本机分析（不再靠拍照）。
3. 同一轮顺带回答两个悬案：打字回显=输入栈生死（内置 PS2 键盘优先测试）；
   日志里看 IntelXe probe/held-display 与 USB attach 的真实状态。
4. `/tmp/r16-IntelXeFB.kext`（440 仓库 GPU_and_Sleep 版 0.1.7，MTL 匹配含 7D55，
   仅依赖 Apple 系 kext）已备好未启用——待日志定性后于第 17 轮决定是否入 EFI。

第 16 次判据：

- root# 出现且打字回显 → 输入栈活，日志采集后关机带回；
- root# 出现但无回显 → 输入死，拍照带root# 画面；
- 提前 panic/重启循环 → 拍最后一屏。

---

## 第 16 次结果与第 17 次改动

第 16 次结果：`-s` 被 Recovery 环境忽略——boot 照常走完整用户态
（bluetoothd/iconServices/BlueTool 照常启动，无 root# shell）。
教训：Recovery ramdisk 的 launchd 不实现单用户路径，`-s` 只对完整安装的系统有效。
diag16.sh 留在 U 盘上，装机完成后有用。

第 17 次改动（显示驱动第二尝试）：

1. 注入 `IntelXeFB.kext`（440 仓库 GPU_and_Sleep 定制版 0.1.7，源码补丁在
   440 的 SourcePatches/IntelXeFB）。关键事实：
   - OSBundleLibraries 只有 Apple 系 kext——**不依赖 IntelXe.kext，可独立加载**；
   - IntelXeFB-MTL personality IOPCIDevice 匹配含 0x7d558086，IOProbeScore 60000，
     IOMatchCategory=IOFramebuffer；
   - 二进制 strings 明示 MTL 走 **adopt-only GOP 模式**（"Meteor Lake (8086:xxxx):
     adopt-only GOP mode (Display 14.00 AUX EDID + scaling + HiDPI + pipe gamma +
     sysmem flips + hw cursor, no C20 modeset)"）——收编固件 GOP 显示并发布
     IOFramebuffer，无需 modeset 引擎，正是安装期要的"无加速出画面"。
2. 移除 `-s`（Recovery 下无效；避免将来装好系统后误触发单用户）。
3. IntelXe.kext 保留（对齐 440 运行态：IntelXe + IntelXeFB 并存是被 440 验证的组合）。
4. config sha256 `ebd4f3e3…`，ocvalidate 0 issues，已同步 U 盘 + efi/ + 交换文件。

第 17 次判据：

1. 面板切 GUI → 装机；
2. 外接屏（HDMI/Type-C DP）有画面、内屏无 → 显示栈活，做面板路由；
3. 仍无画面 → 拍启动中段（内核阶段 15-30 秒处，找 IntelXeFB: 开头的行）+ 结尾各一张。

---

## 第 17 次结果与第 18 次改动

第 17 次结果（三张照片）：结尾与 14/15 次相同（用户态照跑、无 GUI）。
**新信息在启动中段**：AppleUSBHostCompositeDevice selected configuration 1、
DriverKit AppleUserHIDDrivers 反复 waiting 后 Successfully spawned、
job state=running——**USB 设备枚举与 DriverKit HID 服务栈是活的**
（键盘 HID 链路通，只是无界面消费事件）。IntelSSTDMIC loaded。
用户称"多了一行"——疑似 IntelXeFB 的某行输出，照片过曝无法确读。

第 18 次改动（八函数假说）：

本机 iGPU 在 PCI 上呈现为 8 个 VGA function（00:02.0-.7 全是 7D55；
DSDT 只有 00:02.0）。任何按 IOPCIMatch 探测的帧缓冲驱动都会碰全部 8 个，
在错误 function 上 adopt/claim IOFramebuffer 的风险真实存在——这也能解释
440 正常而本机所有显示路线全哑。改动：对 00:02.1-7 注入标准禁用配方
`name=<unused>` + `class-code=<FFFFFFFF>`，只留 00:02.0 给显示栈。
IntelXe + IntelXeFB 保留。config sha256 `c678f787…`，ocvalidate 0 issues。

验证方式改变：本轮请用户录**开机视频**（30-60 秒全程）或中段连拍——
找 `IntelXeFB:` 行（成功 attach 会打印 "Meteor Lake (8086:7d55): adopt-only
GOP mode"）。外接显示器测试仍然有效（零软件变量）。

---

## 第 18 次视频逐帧分析结果（记录）

方法：ffmpeg 抽帧（全片 2fps + 87-102s 原生帧率）+ 锐度筛选 + tesseract OCR
+ 相邻帧对齐拼接。结论：

1. boot-args 正确生效（两帧可读，含 -intelxe_allow_mtl intelxefb_hidpi=1，无 -s）。
2. 18 个 CPU Enabled（MADT 工作）；我们全部 SSDT 被加载（PNLF 表名 XEGFX 可见）。
3. **2 张表加载失败（AE_ALREADY_EXISTS，2 failures / 33 successful）**：
   表名 GPRW（我们的 SSDT-GPRW）与 SadtEC。GPRW 失败疑似：DSDT 中 GPRW 方法
   未被改名命中（非序列化 flags），仍定义 GPRW → 我们的 SSDT-GPRW 再定义 GPRW
   → 冲突被丢弃 → GPRW→XPRW 修复实际未生效。不致命；修复思路：把两条重命名的
   TableSignature 限定为 DSDT。装机后再验。
4. USB 栈完全活：HP 3MP Camera、USB Optical Mouse、Rapoo Gaming Keyboard 全部
   enumerated；DriverKit AppleUserHIDDrivers spawned；ELAN0703 触控板经
   VoodooI2C 进入 Precision Touchpad Mode；ApplePS2Controller 注册通知消费者。
5. **IntelXe.kext 注入成功但疑似自弃**：模糊帧可读 ...enable because of the
   boot-arg -intelxe_allow_mtl / ...not possible: remove -intelxe_allow_mtl to
   go back / ...unsigned (ID:50)... → 解读：MTL 解锁路径要求 Metal 插件
   （NMXAccel 系），装机期不存在/未签名 → 驱动放弃。
6. 未见 IntelXeFB attach 行（匹配段滚动过快无法判读）。
7. 时间线：菜单 0-35s，booter 注入 35-88.5s，内核阶段 88.7-91.5s，
   launchd/用户态 91.5s 起，结尾与 14/15 次相同。

## 第 19 次改动

**IntelXe.kext 停用（文件保留，Enabled=false）**，IntelXeFB.kext 单独承担显示
（adopt-only GOP 模式 = 收编固件 GOP 发布 IOFramebuffer，无需 Metal 插件）。
config sha256 `d6d0febc…`，ocvalidate 0 issues。efi/ 已同步；U 盘在写入时被拔出，
待插回重新同步并校验。

判据：GUI=装机；仍无 GUI=下轮注入 NMXAccel/NMXAGDC（GPU_and_Sleep）喂饱
IntelXe 的插件依赖，或读 IntelXeFB 二进制定位其失败路径。

---

## 第 19 次结果与第 20 次改动（纠错）

第 19 次结果（1080p 视频，逐帧+OCR 全窗口扫描 47-72s）：IntelXeFB 注入成功
（booter 行清晰），但内核阶段**零输出**——没 attach。二进制分析：IntelXeFB
导入 IOService::waitForMatchingService，字符串含 "display interrupt through
IntelXe.kext"、"power events registered with IntelXe.kext"、独立字符串
"IntelXe" → 它在运行时等待 IntelXe 的服务；IntelXe 不在（r19 停用）→ 静默等待/放弃。

**纠错**：IntelXe 的启动消息原文是 "IntelXe: !!!!!!!! untested hardware: a hang
or a panic is possible; remove -intelxe_allow_mtl to go back. What is known: %s"
——未测试硬件**警告**，驱动继续跑；第 19 轮据误读停用 IntelXe 是错的。
另发现 IntelXe 二进制内嵌文档：默认 = "the firmware framebuffer will show the
desktop"（IntelXeHeldDisplay 类持有固件帧缓冲）；intelxe-held-display=fb（或
intelxe_helddisplay=1）= 改由 IntelXeFB 显示。

第 20 次改动：恢复 IntelXe.kext（Enabled=true）+ 保留 IntelXeFB.kext，
boot-args 追加 `intelxe-held-display=fb intelxe_helddisplay=1`（文档写明的
IntelXeFB 非加速显示模式）。config sha256 `0edce314…`，ocvalidate 0 issues，
U 盘 + efi/ 双写并校验。

第 20 次判据：GUI=装机；仍无 GUI=下轮注入 NMXAccel/NMXAGDC（GPU_and_Sleep）
或定位 IntelXe 引擎初始化卡点（GuC/GSC）。

---

## 第 20 次视频复核 + PC00._CRS 根因调查（第 21 次前分析）

第 20 次视频（VID_20261226_163956.mp4，1080p 72.3s）原生帧率 46-53s 窗口
锐度帧 OCR：IntelXe 警告行清晰可读（"8086:7d55 ... NOT SUPPORTED: starting
anyway because of the boot-arg -intelxe_allow_mtl"），位于 ~49.3s，仅 0.4s 后
即进入 FSCompression/NVMe/launchd 阶段——**警告之后无任何 IntelXe 引擎
初始化输出，IntelXeFB 依旧零输出**，用户态照常。驱动过了 ID 检查但从未
走到显示阶段。

PC00._CRS 调查（root-cause 候选 #1）：
- 440 仓库 config.plist 的 ACPI>Add 注释写明其 DSDT.aml 含
  "HDAS, static PC00._CRS, USB 10/2, I2C1.TPL0, XHCI fixes"，但其
  提交的 DSDT.aml 反编译后 _CRS 方法与我们 OEM DSDT **逐字节相同**，
  HDAS 未改名 → **仓库里的 DSDT.aml 不是他们实机的最终版**，static
  _CRS 实现未公开。
- _CRS 机制（两边相同）：PC00._CRS 动态方法从 SA NVS（SANV 区域，
  本机基址 0x63E77698，长度 0x138）读 M32B/M32L（32 位 MMIO 窗口）与
  M64B/M64L（64 位/4G 以上 MMIO 窗口）填入 BUF0 模板；M64L==0 时
  **不产生任何 4G 以上 MMIO 窗口**。
- 字段偏移（脚本 ~/.capy/work/sanv-offsets.py 解析 DSDT 确认）：
  SANV.M64B@0x7E(64bit)、M64L@0x86(64bit)、M32B@0x92、M32L@0x96；
  PCHA 在 PNVA 区域 @0x4A9；SBSB/SBSL/SIOB/SIOL/SMEB/SMEL/SPMB/SPML
  在 GNVS @0xCEF-0xD05。
- 本机 Linux 侧 iGPU BAR 实况（dmesg，未重分配）：BAR0
  0x4018000000-0x4018ffffff（16MB）、BAR2 0x4000000000-0x400fffffff
  （256MB），另有 7 个 VF BAR 由 Linux 分配在 0x401a000000-0x4020ffffff。
  macOS 若 _CRS 无 4G 以上窗口 → iGPU BAR 分配失败 → 一切帧缓冲路径
  （generic display driver、IntelXeFB、UEFIGraphicsFB）静默失败——与
  第 14-20 轮症状完全一致。
- samwu07 项目（XeGfx/ThinkBook 14+）的对应发现：GOP 帧缓冲在 stolen
  memory、GFX0 两个 BAR 之外，IONDRVFramebuffer 无法上线——同一症状
  家族的另一种成因；其修法是 kext 把 console 范围补进 GFX0 设备内存。
- 待办：sudo /dev/mem 读 SANV@0x63E77698 的 0x138 字节，解出
  M64B/M64L/M32B/M32L/PCHA 实际值。若 M64L=0 或过小 → 打 static _CRS
  补丁（DSDT-fixed.dsl 中把 M64L==Zero 分支和 Else 换成硬编码
  M64B=0x4000000000、M64L 覆盖 0x4000000000-0x4028000000 即 0x28000000，
  视 NVS 实测调整）→ iasl -f 重编 → ocvalidate → U 盘双写 → 第 21 轮。

### _CRS 实锤 + 第 21 次改动（DSDT static _CRS）

实测（root /proc/iomem）：PC00._CRS 由 Linux 解析出的 4G 以上窗口是
`4000000000-3ffbfffffff`——**MIN > MAX 的倒挂坏窗口**（SA NVS 的 M64L
读数为 0xFFFFFFFFC0000000，等效 -1GiB）。32 位窗口
0x80000000-0xbfffffff 正常。Linux 无视坏窗口自行分配（iGPU BAR0/2
在 0x4018000000/0x4000000000），macOS 信任 _CRS → 无可用的 4G 以上
MMIO 窗口 → iGPU BAR 无法安放 → 一切显卡路径静默失败。与第 14-20 轮
症状闭环；也解释 440 的 "static PC00._CRS"。

第 21 次唯一改动（config 不动，sha256 仍 0edce314…）：
- DSDT-fixed.dsl PC00._CRS：M64L==Zero/Else 块替换为硬编码
  M2LN=0x40000000、M2MN=0x4000000000、M2MX=(M2MN+M2LN)-One
  （1GiB @256GiB，覆盖 BAR2 256MB@0x4000000000、BAR0 16MB@0x4018000000
  与 VF 区 0x401a000000-0x4020ffffff）；
- 删除 _CRS 内的 If ((PCHA != Zero)) 覆盖块（防运行时再次写坏）。
- 备份 DSDT-fixed.dsl.bak-dyn-crs；iasl -f 重编：3 Errors=已知 6141 ×3
  （PS2M/TPL0/TPD0），AML 349832B；反编译回读确认 M2 静态值在位、
  PCHA 块已移除；efi-min/ 与 efi/ 已同步（三份 sha256 一致）。
- U 盘当前未挂载，待插上写入 EFI/OC/ACPI/DSDT.aml（双写校验）。

第 21 次判据：GUI=装机；仍无 GUI=第 22 轮重新启用 UEFIGraphicsFB
（samwu07 实证该路径不依赖 iGPU BAR）并按需回滚此 DSDT 补丁对照。

- U 盘写入完成（第二次尝试；第一次在设备掉线时其实已落盘，导致 bak 一度
  被新 AML 覆盖，随后用 DSDT-fixed.dsl.bak-dyn-crs 重编了真正的回滚版）：
  DSDT.aml = d9b451f9（static _CRS，cmp+sha 双读一致）；
  DSDT.aml.bak-r20-dyncrs = 209f4d07（回滚用）；config 仍 0edce314。

---

## 第 21 次结果与第 22 次改动（纯原生化显示路径）

第 21 次结果（VID_20261226_173107.mp4，1080p 98.8s）：仍无 GUI；流程同第 20 轮
（IntelXe 警告 ~52.8s → 静默 → 用户态 → 控制台 ~70s 冻结至 99s）。但首次挖掘
U 盘上的 OpenCore 日志（opencore-2026-12-26-092930.txt）得到三个事实：
1. 新 DSDT 已生效（"Replaced DSDT of 349832 bytes"）→ static _CRS 在跑但显示
   仍不亮，_CRS 单独不是充分修复（保留它，无害且 Linux 实测窗口确实坏）。
2. **IntelXeFB 自 r17 起 OC 预链接一直 "Invalid Parameter"（注入失败）**——
   其内核零输出之谜解开；它是 Library_Extensions（装机后 /L/E 用），本就不该
   以注入方式装载。config 已将其条目删除。
3. GOP：面板原生 2560x1600，GOP mode 0/9，framebuffer 0x70800000，
   size 0xFA0000（16MB，stolen memory 区 0x64000000-0x787fffff 内）。

另确认：IONDRVSupport.kext（BaseSystem 内， personalities：
IOPCIDevice+name display / IOPlatformDevice+name display / IOPCIDevice
class 03000000）是 Tahoe 的通用显示路径；acidanthera UEFIGraphicsFB 的
机制 = 读 PE_state.video 并把帧缓冲作为 deviceMemory 提供给
IONDRVFramebuffer（README 的 name=unused+class-code=FFFFFFFF 正是 r18
做过的 8 function 注入）；440 两份 config 的 Booter/UEFI/Kernel quirks
与 ours 完全一致，DeviceProperties 只有音频 device-id（他们连 8 function
禁用都没有）。

**第 22 次唯一变量：IntelXe 从第 14 轮起每一轮都在（r19 误关一轮）——
从未测过"零显卡 kext + 零 intelxe 参数"的纯原生态**（= 440 InstallOnly
等价物）。IntelXe 默认模式即"持有固件帧缓冲"，卡死在警告后可能攥住
固件帧缓冲堵死正常显示路径。

第 22 次改动：IntelXe.kext Enabled=false；IntelXeFB.kext 条目删除；
boot-args 去掉 -intelxe_allow_mtl intelxefb_hidpi=1 -intelxe_nogsc
intelxe-held-display=fb intelxe_helddisplay=1（剩 keepsyms=1 -v
debug=0x100 alcid=68 amfi=0x80 ipc_control_port_options=0 -xcpm_ipi
-vi2c-force-polling）。config sha256 0dcc31cb…，ocvalidate 0 issues，
efi-min/efi/U 盘三写一致，U 盘留 config.plist.bak-r21。

第 22 次判据：GUI=根因为 IntelXe 卡死挡路 → 第 23 轮按 440 终态恢复
IntelXe（默认模式，无 held-display 参数）；仍无 GUI=原生态显示路径
本身在本机失败 → 第 23 轮上 UEFIGraphicsFB（+ 必要的 "display" 设备
来源调查）。

---

## 第 22 次结果（照片）与第 23 次改动（UEFIGraphicsFB 路线）

第 22 次结果（IMG_20261226_185927.jpg，10:59:13 控制台）：**WindowServer
(pid 77) 首次被看到在跑**——"unorking domain / draining messages /
failed lookup HIDSensing"——比第 21 轮（冻结在 storagekitd/softwareupdated
"created"）走得更远；但面板仍是控制台 = 显示仍未交接。（U 盘本轮未挂载，
未能取 OC 日志复核 vanilla 配置是否被消费——用户照片为准。）

解读：IntelXe 移除后 WindowServer 活了并跑进 XPC 世界，但没有任何
IOFramebuffer 交接显示。结合 samwu07 的发现（GOP 帧缓冲在 stolen memory、
GFX0 BAR 之外 → IONDRVFramebuffer-on-GFX0 上不来）与 WTL issue #4（同款
7D55 装机期 "UEFIGraphicsFB 无 display 节点" 问题未解决）：缺的是
name="display" 的挂点。UEFIGraphicsFB 的机制（源码已读）：start() 读
PE_state.video，把帧缓冲设为自己的 deviceMemory，registerService 后由
IONDRVFramebuffer（IONDRVSupport personality 2：IOPlatformDevice
name="display"）绑定点亮。两边 DSDT（我们的和 440 的）都没有 _HID
"display" 设备 → UEFIGraphicsFB 无处绑定。

第 23 次改动（config 之上加两件，均为固件帧缓冲显示路径这一件事）：
1. UEFIGraphicsFB.kext（440 仓库原样，32.5KB）→ efi-min/efi Kexts/，
   config Kernel>Add 启用；
2. SSDT-DISP.dsl：Scope (\_SB) { Device (DISP) { Method (_HID){Return
   ("display")} _STR Unicode _STA 0x0B } }——字面量 "display" 不是合法
   EISA ID，iasl 6136 拒收 Name 写法，故用 Method 返回（112B AML，0 错误）；
   ACPI>Add 挂载。
其余保持第 22 轮（无显卡 kext、无 intelxe 参数）。config sha256
0b016ea5…，ocvalidate 0 issues。U 盘未插，待写。

第 23 次判据：视频 OC 段找 "Prelinked injection UEFIGraphicsFB ... -
Success"；内核段找 "UEFIGraphicsFB: Framebuffer is at 0x70800000
(width 2560 height 1600 …)"；出现后 verbose 应切换到 GUI。
若注入又 Invalid Parameter → IOGraphicsFamily 符号依赖问题（同
IntelXeFB），换思路：把 SSDT-DISP 直接挂给 IONDRVSupport personality 2
（无 deviceMemory，需另想办法）或自写 mini-kext。

### 第 23 次补记：配置里 UEFIGraphicsFB 是历史遗留的 Enabled=false 条目

第 23 次启动（19:13）OC 日志（111348）复核：SSDT-DISP **已加载**
（"Inserted table SSDT OEM 5053494454445353 (=SSDTDISP LE) of 112 bytes
at index 51"——之前 grep 'DISP' 漏掉是因 OEM ID 以小端十六进制打印），
但 UEFIGraphicsFB.kext **没有注入**：config 里本就有早期轮次的
UEFIGraphicsFB 条目（Enabled=false，r14 停用），r23 脚本的
"已存在则不加"逻辑没有把它翻成 true。已修复：现有条目 Enabled=true，
config sha256 4afad378…，ocvalidate 通过，efi-min/efi/U 盘三写一致
（WRITE-VERIFIED）。另一发现：19:20 的 112003 日志 0 条 Prelinked
注入 = 那次没进 macOS（可能误启 Windows/OpenShell），无诊断价值。
19:16:14 写盘的 111348 日志 = 第 23 次真实记录（r23 配置 + kext 未启用
= 实际等效第 22 次复跑）。

---

## 🎉 第 23 次（修复后）= GUI 成功，装机流程开始

用户报告：成功进入 GUI，已在安装器里把 nvme0n1p5（150G）格式化为 APFS。
**Round 1 的"让安装器出 GUI"目标达成。** 显示问题最终根因链：
1. OEM _CRS 的 4G 以上 MMIO 窗口倒挂（SA NVS M64L=-1GiB）→ r21 static _CRS 修复（必要非充分）；
2. 缺 _HID "display" 的 ACPI 节点 → r23 SSDT-DISP（\_SB.DISP，_HID 经 Method 返回
   "display"）+ UEFIGraphicsFB.kext（读 PE_state.video=0x70800000/2560x1600 设为
   deviceMemory）→ IONDRVFramebuffer 点亮固件帧缓冲。
注意：r23 的 kext 条目是历史 Enabled=false，第一跑（19:13）没注入；翻 true 后
（config 4afad378…）成功。

当前卡点：安装器网络步骤。U 盘是 Recovery/BaseSystem 性质（960MB），
"重装 macOS"需在线下载完整安装包（~15-17GB）。无线网卡为 Intel CNVi
（installer 内无驱动，识别不了）；有线 RTL8111 驱动正常（RealtekRTL8111）。
校园网登录问题：Linux 侧登录一般不延续到 macOS（会话/每连接认证），
除非有 MAC 无感知认证。候选路径：
(a) iPhone USB 共享网络（macOS 原生支持）；
(b) Recovery 环境自带 Safari，网页认证校园网可直接登录；
(c) CachyOS 侧下载完整 InstallAssistant（~17GB）重做离线安装 U 盘（最稳）。
