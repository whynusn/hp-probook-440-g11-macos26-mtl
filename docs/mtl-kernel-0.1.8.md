# 内核态 MTL 移植调研：blackrion/intelxe-mtl（0.1.8 + Meteor Lake bring-up）

日期：2026-12-28。目标：把上游 0.1.8 的 `IntelXe.kext` 内核修复（`MEMORY_CAT_ERROR`、display boost 分步提频、workaround audit 等）带到本机 MTL（8086:7D55），替代 440 的闭源 0.1.7 fork。

## 结论

- `blackrion/intelxe-mtl`（分支 `mtl-bringup`，单 commit `7dcc9ed`）是 0.1.8 源码 + MTL bring-up，目标设备就是 8086:7D55（`docs/design/DESIGN-meteor-lake.md`、`MTL-M1b.md`）。
- 进度：**M1a/M1b 已实现**（平台描述、系统内存路径、xelpg PAT/MOCS、MTL LRC、GuC/HuC 固件、GGTT/PPGTT 系统页表、GEM_CREATE 系统放置、提交/复位）；**M2（ANV/Metal）、M3（内屏/IntelXeFB）、M4（媒体 GT/电源）仍是设计稿**。
- 本机已用 MacKernelSDK + 固定固件成功编译出 `IntelXe.kext` 0.1.8（含 `IntelXe-MTL` personality `0x7d558086`），host 测试通过；**未安装到 EFI**——缺 M3/M4，装上会失去 440 0.1.7 已有的内屏/媒体支持。

## 构建步骤（本机已验证）

```sh
# 固件：mtl_guc_70.bin（sha 7794f0b6…，GuC 70.53.0）、mtl_huc_gsc.bin（sha 3ea23f39…，HuC 8.5.4）、
#       bmg_guc_70.bin、bmg_huc.bin（从 0.1.8 构建树复制）
mkdir -p ~/.capy/work/mtl-fw && cd ~/.capy/work/mtl-fw
curl -fsSL -o mtl_huc_gsc.bin https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261019/i915/mtl_huc_gsc.bin
cp ~/.capy/work/build018/firmware/{mtl_guc_70.bin,bmg_guc_70.bin,bmg_huc.bin} .

cd ~/.capy/work/blackrion/kernel/IntelXe
python3 build.py --sdk ~/.capy/work/build018/external/MacKernelSDK \
    --firmware ~/.capy/work/mtl-fw --output ~/.capy/work/build-mtl --only IntelXe
# 输出 ~/.capy/work/build-mtl/IntelXe.kext（0.1.8，2.49 MB，x86_64）
```

## Host 测试（本机结果）

```sh
cd ~/.capy/work/blackrion/kernel/IntelXe/tests
c++ -std=c++17 -O1 -I.. -o /tmp/platform_test platform_test.cpp ../xe_platform.cpp && /tmp/platform_test
# PASS: 1877 checks, 0 failed (140 ids, 18 entries)
# probe_mtl_test: 27 checks passed
# probe_css_test: 24 checks, 0 failed
# mtl_m1a_test: MTL M1a passed
```

`mtl_m1b_test` 需要额外源文件（`xeGemCreateCheck`），`mtl_m4_test` 需要固件目录，未跑。

## 与 440 0.1.7 fork 的差距

440 的 0.1.7 二进制有这些 MTL 补丁，blackrion 0.1.8 源码里没有：

- `surfvram_ccs`、`sys_flat_ccs`、`sys_pool`、`suspend_d3hot`、`vcs_flush_ccs`、`ws_high_prio`
- 内屏（IntelXeFB MTL 显示路径）、媒体 GT（HuC/GSC 认证、VCS）——对应 blackrion 的 M3/M4

所以 0.1.8 内核要上本机，需要等 blackrion 完成 M2–M4，或拿到 440 的 MTL 分支源码。当前继续用 440 0.1.7 `IntelXe.kext` + 0.1.8 用户态/IntelXeFB 合并版。
