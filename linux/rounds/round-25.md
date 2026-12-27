# Round 25 — 离线安装器首次启动：dyld 缓存 panic 根因与修复（2026-12-27）

## 现象

- OC 菜单出现新条目 "Install macOS Tahoe"（p2 离线安装器）✓，另有旧条目 "macOS (dmg)"（p1 恢复环境，联网，勿用）。
- 选新条目启动两次，两次都 panic，且 **panic 偏移完全相同**：
  `CODE SIGNING: process 1[launchd]: rejecting invalid page at address 0x7ff824b7d000 from offset 0x1fe33000 in file "/System/Library/dyld/dyld_shared_cache_x86_64"`
  → `CS_KILLED initproc failed to start`（launchd 校验 dyld 共享缓存失败被处决）。
- 启动链本身已全通：OC → boot.efi → XNU 内核 → launchd 启动（里程碑）。

## 根因

自写 dmg2raw.py 转换器（blkx raw mish 解析）把 BaseSystem.dmg 转成 HFS+ 时，**3 个文件内容损坏**（大小相同、字节不同）：
- `System/Library/dyld/dyld_shared_cache_x86_64`（760,791,040 B）← 就是 panic 的元凶
- `usr/standalone/i386/Firmware.scap`（15,729,264 B）
- `System/Library/PrivateFrameworks/TextToSpeech.framework/Versions/A/Resources/Rules.zrulepkg`（6,650,079 B）

判定方法：用 7-Zip 直接从原始 BaseSystem.dmg 解出整棵树（`work/bs-7z/`，7z 能正确处理 HFS+ decmpfs），与 p2tree 逐文件 sha256 对比（root 权限，scripts/compare-trees.py）：
- ok=37735，size_diff=0，**content_diff=3**，missing=1007（全是符号链接），skipped_zero=9551（7z 把硬链接成员写成 0 字节，p2tree 有真实内容，正常）
- 7z 解出的 dyld 缓存 sha256 = `e5f4c3ff1cd2d985d6c3d370aa34a22034f6f815bcc4a2f0a044093e39e7dceb`（两次独立解包一致，文件头 "dyld_v1  x86_64" 正常）
- 之前"约 1.3 万个文件坏了"的说法是误报：那是非 root 跑 rsync -rcn 时读不了 root-only 文件产生的假差异；root 权限的 python 对比才是权威 → **只有 3 个文件坏**。

## 修复过程（踩坑记录）

1. repair3 脚本用 `rsync -a --files-from` 补 3 个文件 → **没生效**：rsync 默认 quick-check（大小+mtime），7z 解出的文件大小和 mtime 与原文件一致，被跳过。校验时发现 stick 上 dyld sha 仍是旧的 f7617685…。
2. repair4（scripts/repair4-stick-3files.sh）改用 `cp -f` 强制覆盖 → 成功：
   - stick 上 3 个文件 sha256 与 7z 源一致 ✓（dyld = e5f4c3ff…）
   - 全树 gate（stick vs p2tree，排除 .app 和这 3 个文件）：0 真实差异（6 条是 root-only 文件非 root 读不了的假阳性）
   - `udisksctl unmount -b /dev/sda2` 干净卸载

## 遗留

- p2tree 母本里这 3 个文件仍是旧内容（root 所有，未改）；仅影响以后重刷 U 盘，届时需 sudo 用 bs-7z 覆盖。
- 待真机验证：重启 → OC 选 "Install macOS Tahoe" → 应进入安装器界面（不再 panic）。
- 若再 panic：拍末页照片，看 offset 是否变化。

## 补记（2026-12-27 13:50 本地）：第二次 panic —— 属主问题

- 修复 3 个文件后重启，panic 变了：`map('dyld_shared_cache_x86_64'): owned by uid=1000 instead of 0` → `dyld cache "(null)" not loaded` → `Library not loaded: /usr/lib/libSystem.B.dylib` → pid 1 exited。
- 说明：dyld 缓存内容校验已通过（不再报 code signing 错），但 repair4 用 wangyu 身份 cp -f 写进 udisks 挂载点，文件在 HFS+ 上的属主变成 uid 1000；macOS 内核要求 dyld 共享缓存属主必须是 root（uid 0）。
- 修复：scripts/fix-stick-owner.sh（sudo 挂载 /dev/sda2 到 /mnt/usb-p2，chown/chmod --reference=p2tree 恢复 3 个文件属主/权限：dyld 0:80 755、Firmware.scap 0:0 644、Rules.zrulepkg 0:0 644），校验 dyld sha 仍为 e5f4c3ff…，干净卸载。
- 注：`Install macOS Tahoe.app` 整棵树属主是 uid 1000（wangyu 组装），p2tree 与 U 盘一致；应用属主非 root 在 macOS 上正常，不影响启动。
- 教训：往 HFS+ U 盘写文件必须 root 身份（或写后 chown 0），否则属主变成挂载用户。
