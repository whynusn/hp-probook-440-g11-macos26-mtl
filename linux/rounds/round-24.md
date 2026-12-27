# Round 24 — 离线安装 U 盘构建与全量校验（2026-12-26）

## 结果：U 盘构建完成，全树校验 0 差异 ✅

- U 盘（Kingston DataTraveler 100 G3 57.7G，/dev/sda）：
  - p1 = KINGSTON FAT32 1.2G：`EFI/OC`（config fd684221… ✓、DSDT static-CRS + SSDT-DISP、UEFIGraphicsFB.kext、apfs_aligned.efi）+ `com.apple.recovery.boot`（原恢复环境 26.6.2 后备）
  - p2 = "Install macOS Tahoe" HFS+ 56.6G：BaseSystem 文件树 + 根目录完整 `Install macOS Tahoe.app`（含 SharedSupport.dmg 18,364,018,047 字节）
- 终验（repair2 脚本，2026-12-26 20:50 前后）：
  - SharedSupport.dmg sha256 = 72d8b6820595dc36ac27f43511c3b881dccb10b38ab60095085f3df9ce37d969（与源一致 ✓；其 SHA-1 = f348bd397eaa927a5472227ae8d5ed25172f56f6 ✓）
  - 全树 rsync -c 校验比对：**0 个文件需重传、0 个错误**（此前 repair1 修复了约 47 个校验不过的小文件 + 一个因 EIO 未建成的 IconRendering.framework/Versions 目录，repair2 复验全部干净）

## 事故与教训

1. **哈希算法混淆（我方错误，虚惊一场）**：把 SHA-1 期望值（f348bd39…）去比 SHA-256 结果（72d8b682…），第一轮误判 U 盘大文件损坏。此后两轮“重拷”实际是冗余但无害（结果一致）。教训：校验脚本里必须把算法名和期望值成对写死。
2. **USB 通路不可靠（真问题，已缓解）**：U 盘原先插在 USB2（480M）速率的 hub 通路；首轮拷贝出现 47+ 个文件校验不过、mkdir EIO（硬件级 I/O 错误）。换到机身直连 5Gbps 口后，repair2 的补拷与全树复验 0 错误 → 环境本身可用，但 U 盘品质存疑，后续装机过程若再出现读取错误应立即怀疑介质。
3. **终端“按 Done”会杀掉正在跑的命令**（第一次 finish-stick rsync 就是这么被终止的）；后台长任务一律用 setsid nohup 点火 + 日志轮询。
4. FAT32 分区 cp -a 保所有权会失败 → rsync --no-owner --no-group --no-perms；HFS+（内核 hfsplus 驱动）可 cp -a，但 mount 需 root，lsblk -r 标签带空格显示为 `Install\x20macOS\x20Tahoe`。

## 下一步（Round 25：首次离线装机启动验证）

1. U 盘保持插在直连高速口 → 重启 → F9/F10 选 U 盘（OC）。
2. OC 选择器应出现 p2 的 "Install macOS Tahoe"（macOS Installer）条目 + p1 的恢复环境条目；选 **p2 条目**。
3. 判据（离线安装验证）：进入安装器后选磁盘（p5，150G，先抹成 APFS）直接可装，**不出现联网步骤**。
4. 证据：末页拍照 + U 盘 p1 根的 `opencore-*.txt` 日志带回。
5. 若 OC 不识别 p2 直接启动（唯一未真机验证环节）：后备 = p1 恢复环境（需联网下载完整包，则另想网络方案）。

工具脚本：scripts/finish-stick-offline.sh、scripts/repair-stick-dmg.sh、scripts/repair2-stick-dmg.sh（+start-*.sh 点火器）；日志：work/finish-stick.log、work/repair-stick.log、work/repair2-stick.log。
