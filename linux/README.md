# 前期工作（CachyOS 侧，2026-12-25 ~ 12-27）

这里是装机前在 CachyOS 里做的全部工作，从 CachyOS 的 btrfs 分区 `/home/wangyu/src/hp-xegfx/` 只读提取出来（macOS 不能原生挂载 btrfs，用纯用户态 btrfs 读取脚本按文件拷出）。时间线和结论见 [`../docs/efi-and-boot.md`](../docs/efi-and-boot.md)。

## 目录

| 路径 | 内容 |
|---|---|
| `PLAN.md` | 总计划：硬件实测、参考仓库、技术路线、Phase 0–4、回合制协议 |
| `rounds/` | 回合记录 `round-00.md` ~ `round-27.md`（每轮做了什么、结果、下一步） |
| `scripts/` | 41 个 CachyOS 侧脚本：分区（`partition-round1.sh`）、DSDT 补丁（`patch-dsdt-*.py`、`build-dsdt.sh`、`fix-dsdt-dsl.py`、`dsl-scope.py`、`make-madt.py`）、OpenCore config 补丁（`patch-config-*.py`）、安装器 U 盘修复（`repair*-stick*.sh`、`fix-pkgdmg.sh`、`rebuild-stick-offline.sh`）、GRUB 简化（`simplify-grub*.sh`、`dump-grub.sh`）、EFI 诊断/修复（`diag-efi.sh`、`fix-efi-fsck*.sh`） |
| `acpi/` | DSDT 各阶段版本和自定义 SSDT：`DSDT-original.dsl`（原始反编译）、`DSDT-fix.dsl`、`DSDT-patched.dsl`、`DSDT-fixed.dsl`（最终版）、`DSDT-fixed.dsl.bak-nohide` / `.bak-dyn-crs`（中间备份）、`DSDT-old.dsl`、`SSDT-DISP.dsl`（补 `_HID="display"` 节点）、`ssdt/SSDT-1..29.dsl`（原始 SSDT 反编译） |
| `reports/` | `linux-baseline.txt`（CachyOS 侧硬件/引导基线）、`SysReport/`（OpenCore SysReport：ACPI 原始表、PCI、CPU、GOP、Audio、Drivers）、`acpi/edid-eDP-1.bin`（内屏 EDID） |
| `logs/` | 过程日志：`diag-efi.txt`、`grub.cfg.txt`、`grub-menu.txt`、`grub-simplify*.txt`、`fix-efi*.txt`、`repair*-stick.log`、`finish-stick.log`、`fix-pkgdmg.log` |

## 没有放进来的东西

- `work/` 里的大块中间产物：`InstallAssistant-26.7-25G229.pkg`（18 GB）、`SharedSupport.dmg`（18 GB）、`p2-stage/`、`p2tree/`、`basesystem/`、`bsx/`、`payload-x/`、`payload.cpio`、`BaseSystem.hfs`（2.4 GB）等 macOS 安装器/基础系统暂存目录，以及 `efi/` 里的 kext 二进制（49 MB）。
- 含敏感信息的文件：`efi/EFI/OC/config.plist*`（SMBIOS 序列号/MLB/UUID/ROM）、`work/efi-internal-config.plist`、`reports/opencore-logs/`（OpenCore 日志里有 MLB/序列号）、`reports/SysReport/SMBIOS/`（本机硬件序列号）。需要这些时请在自己机器上重新生成。

## 复现 DSDT 编译

`acpi/*.dsl` 用 iasl（20260408）编译：

```sh
iasl -p DSDT-fixed -tc acpi/DSDT-fixed.dsl
```

`scripts/build-dsdt.sh` 是当时在 CachyOS 上用的完整流程（打补丁 → 编译 → 校验）。
