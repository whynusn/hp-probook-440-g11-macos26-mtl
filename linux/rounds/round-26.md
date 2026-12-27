# Round 26 — 安装器 GUI 点亮后 "安装器已损坏"（error 255）根因与修复（2026-12-27）

## 进展

- 修完 dyld 缓存属主后，离线安装器成功进入 GUI（磁盘选择界面，能看到 "macOS" 目标盘），选盘后弹出：
  "安装无法继续，因为安装器已损坏。重新下载安装器并重试。"（OSISError 255）

## 根因（已实锤）

拆 InstallAssistant.pkg 的 XAR TOC + Scripts（heap 基址 = 28 + toc_len_c = 4331，Scripts 是 gzip cpio）：
- `postinstall_actions/link_shared_support.bash` 官方逻辑：**把 InstallAssistant.pkg 文件本身 ln/cp 成 `Contents/SharedSupport/SharedSupport.dmg`**（pkgdmg 混合体：XAR 头 + TOC + heap 成员 `com.apple.FinderInfo`（就是 18,364,018,047 字节的 UDIF dmg，sha1 f348bd39…）+ 尾部 koly 块）。
- 安装器校验时把它当 pkg 解析（日志 "Getting offset for dmg in pkg" / "data/offset" / "data/length" / "pkgdmg is missing a footer"），我们之前放的是从 pkg 里解出来的**纯 UDIF dmg**（18,364,018,047 字节，没有 XAR 外壳）→ 校验失败 → error 255。
- 参考：vmix.nix 作者在 Tahoe VM 里踩到同一个坑（"OSISVerifyBaseSystemOperation: pkgdmg is missing a footer"），当时没找到解法。

## 修复

- scripts/fix-pkgdmg.sh（sudo 点火）：p2tree 母本用 btrfs reflink 秒替换；U 盘上 `cp InstallAssistant-26.7-25G229.pkg → SharedSupport.dmg`（18,381,960,622 字节，约 40 分钟 @7MB/s），chown 0:0 chmod 644，app 整树 chown root:wheel。
- 终验：U 盘文件 sha256 = 23261873087fcca0432e6ccc293c858ed9ce5d22c528fff801bb1653786fa9ae = pkg 源 ✓；尾部 koly ✓；干净卸载。
- pkg 完整性预检：XAR TOC sha1 匹配、Payload sha1 7fc4b42c… 匹配。

## 下一步

重启 → F9 → OC 选 "Install macOS Tahoe" → 选盘安装，应不再报"安装器已损坏"。
