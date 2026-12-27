# HybridPM：MCHBAR PL1/PL2 守护

`HybridPM-mch.patch` 是相对 440 仓库 `SourcePatches/HybridPM/HybridPM.cpp` 的补丁（0.1.7 版，已含 PL4 109 W 守护和 MTL 0xAA 的 80 MHz HWP 换算）。

## 为什么

HP ProBook 440 G11 的 EC 会在开机和 S0ix 唤醒后把 PL1 17 W / PL2 35 W 写进 MCHBAR `0x59A0`（00:00.0）。实际生效的功耗限制是 MSR `0x610` 与 MCHBAR `0x59A0` 的**较低者**，所以只通过 `debug.hybridpm.pl1_mw` / `pl2_mw` 写 MSR 0x610 和 00:04.0 的 THERM 0x59A0 没用，CPU 仍被压在 17/35 W。

## 改了什么

- 新增 `mchPl1Mw` / `mchPl2Mw`（int，0 = 关闭）、`mchFixes`、`mchLastCheckTsc`。
- `ensurePciMapped()`：MCHBAR 0x5000 页从只读映射改为 `kIODirectionInOut` + `kIOMapAnywhere | kIOMapInhibitCache`（去掉 `kIOMapReadOnly`）。
- 新增 `enforceMchFloor(bool force)`：1 秒节流（force 跳过）；读 `0x59A0`，bit 63 lock 则不动；PL1/PL2 低于 floor 时写回并置 enable 位（bit 15 / bit 47），`mchFixes++`。
- `convertHwpOne()`：CPU 0 上在 `enforcePl4Floor(false)` 之后调用 `enforceMchFloor(false)`。
- `apply()`：在 `enforcePl4Floor(true)` 之后调用 `enforceMchFloor(true)`。
- `pl1Handler()` / `pl2Handler()`：设置 `mchPl1Mw` / `mchPl2Mw` 后立即 `enforceMchFloor(true)`。
- `limitsHandler()`：MCHBAR 行追加 `(mch_fixes=%u, floor PL1 %d mW PL2 %d mW)`。

下限由 `tune.sh` 通过 `debug.hybridpm.pl1_mw 32000`、`debug.hybridpm.pl2_mw 64000` 设置（这两个 sysctl 同时会写 MSR 0x610 和 THERM 0x59A0）。

## 构建

需要 MacKernelSDK 和 Lilu 源码（Headers + Library/plugin_start.cpp）：

```sh
# 目录结构：<repo>/VERSION、<repo>/kernel/HybridPM/{HybridPM.cpp,build.py,LICENSE.Lilu,hpmstat.c}、<repo>/external/MacKernelSDK
python3 build.py --lilu <Lilu 源码目录> --output build
```

`dist/HybridPM.kext` 是实机验证过的二进制（70288 字节，`__text` 13095 字节）。用本补丁 + 当前 Lilu 源码重建的 `__text` 大小与符号地址完全一致（`enforceMchFloor` 0x27c0、`mchLastCheckTsc` 0x6b20、`mchFixes` 0x6ab8、`mchPl1Mw` 0x6abc、`mchPl2Mw` 0x6ac0），仅指令调度有 12 行差异。

## 验证

```sh
sysctl debug.hybridpm.limits
# MCHBAR (00:00.0) ... (mch_fixes=N, floor PL1 32000 mW PL2 64000 mW)
# MSR 0x610 (PKG) ... PL1 32.000 W (on) PL2 64.000 W (on)
```
