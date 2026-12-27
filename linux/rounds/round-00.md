# Round 0 — 准备（在 CachyOS / Windows 上完成，不需要进 macOS）

目标：把安装 macOS 的前置条件准备好。完成后告诉我结果，我进入 Round 1（OpenCore EFI + macOS 安装）。

## 0.1 备份
- 备份 Windows 11 和 CachyOS 里的重要文件到外置盘/云。
- 当前引导项已记录在 `reports/linux-baseline.txt`（Windows Boot Manager + cachyos）。

## 0.2 决定 macOS 放哪（三选一）
- **A. 外置 USB SSD（推荐先做 bring-up）**：不动内置盘；OpenCore 放 U 盘；性能受 USB 限制，但最安全。
- **B. 内置分区（最终日常用）**：删除未使用的 p5 swap（30G）+ btrfs 在线缩 120G → 150G 空闲；需要 CachyOS live USB 来缩 p4 分区表并新建 APFS 分区（根分区在线不能缩分区表）。具体命令下一轮给。
- **C. 从 Windows 缩 NTFS（300G）**：Windows 磁盘管理 → 压缩卷 150G → 未分配空间；macOS 安装器在那里建 APFS。不动 CachyOS，但动 Windows。
- 建议：先 A 做 bring-up（如果手头有外置 SSD），或者直接 B（需要 live USB）。

## 0.3 U 盘
- 准备一个 ≥16GB（最好 32GB）U 盘，exFAT；用于 OpenCore + macOS Recovery + 交换日志（`XEGFX-EXCHANGE/`）。
- 如果选 B，还需要一个 CachyOS live USB（≥8GB）。

## 0.4 HP BIOS（开机 F10）
- 确认 Secure Boot 关闭（Linux 侧已确认 efivar `SecureBoot=0`）。
- 确认 Virtualization Technology 开启（已确认 VT-x）。
- 找一下有没有 DVMT / Video Memory / Graphics Configuration / Primary Display 选项；有的话记录当前值（XeGfxProbe 会读 GGC；ThinkBook 需要 128M stolen）。
- 记录 BIOS 版本（W72 Ver. 01.03.04）。

## 0.5 下载（如果浏览器能访问 GitHub Releases）
- OpenCore 1.0.8 RELEASE：https://github.com/acidanthera/OpenCorePkg/releases/download/1.0.8/OpenCore-1.0.8-RELEASE.zip
- 其他 kexts 我会列清单；先下 OpenCore 即可。
- 说明：本机 curl/git 访问 GitHub 目前间歇性 TLS 失败（release 资产下载不通），如果你浏览器能下，放到 `~/Downloads` 即可。

## 0.6 告诉我的
- 分区方案 A/B/C
- U 盘情况（有没有、多大）
- BIOS 里看到的选项
- 是否下载到 OpenCore
