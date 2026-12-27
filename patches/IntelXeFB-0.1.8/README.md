# IntelXeFB 0.1.8 + 440 补丁（可选，未在实机验证）

把上游 0.1.8 的 `kernel/IntelXeFB/IntelXeFB.cpp` 与 440 的 MTL 补丁合并，编译出 0.1.8 版 `IntelXeFB.kext`（`dist/IntelXeFB-0.1.8.kext`，580976 字节）。

## 文件

| 文件 | 来源 |
|---|---|
| `IntelXeFB-0.1.8-440.patch` | 相对上游 0.1.8 `IntelXeFB.cpp` 的 diff（1502 插入 / 153 删除） |
| `IntelXeBacklight.h` | 440 仓库 `SourcePatches/IntelXeFB/` |
| `IntelXeDmc.h` | 440 仓库 `SourcePatches/IntelXeFB/` |
| `IntelXeCursorPlan.h` | 从已装 0.1.7 `IntelXeFB.kext` 二进制反汇编还原（440 未公开该头文件） |
| `build.py` | 440 仓库的构建脚本（含 LNL/MTL tester personality 和 DMC 固件内嵌） |

## 还原的 IntelXeCursorPlan.h

440 的 `IntelXeFB.cpp` 引用 `IntelXeCursorPlan.h`，但仓库里没有。根据已装 0.1.7 二进制的反汇编还原：

- `kCurPages = 64`（256×256×4 / 4 KB）
- `planDdb(isIgfx, planeBuf, curBuf, wm0, wmSagv)`：`curBuf != 0` 或 `end < start` 失败；`!isIgfx` 时 `end >= 0x3E0` 失败，否则 `curStart = end + 1`；`isIgfx` 时 `bankEnd = (end & 0x800) + 0x800`，`end + 1 + 32 <= bankEnd` 则不缩，否则 `avail = end - start + 1`，`need = max(max(wm0 & 0xfff if bit31, wmSagv & 0xfff if bit31), 0xC0) + 0x60`，`avail < need` 失败，否则 `shrinkPlane = true`、`newPlaneBufCfg = ((end - 32) << 16) | start`、`curStart = end + 1 - 32`
- `curWm0Val() = 0x80010010`、`curWmSagvVal() = 0x80020018`
- `clampCursorDescDim = clamp((256 * space) / panel, 1, 256)`

## 构建

```sh
# 在 0.1.8 源码树里：kernel/IntelXeFB/ 放 0.1.8 的 IntelXeFB.cpp、IntelXeLink.cpp、IntelXeEdid.cpp 等，
# 加上本目录的 IntelXeBacklight.h、IntelXeDmc.h、IntelXeCursorPlan.h，应用 patch，替换 build.py
# firmware/ 放 mtl_dmc.bin（v2.23，52712 字节，sha256 1b3b8261…）和 xe2lpd_dmc.bin（v2.29，60448 字节）
python3 kernel/IntelXe/build.py --only IntelXeFB --sdk external/MacKernelSDK --output build
```

`mtl_dmc.bin` / `xe2lpd_dmc.bin` 从已装 0.1.7 `IntelXeFB.kext` 二进制提取。

## 状态

- 编译零警告，产物 580976 字节。
- 0.1.8 的 VRR window / 热插拔 EDID 对这台 eDP 笔记本用不上，**未在实机验证**，默认不装。
- 还原的 `IntelXeCursorPlan.h` 逻辑基于反汇编推断，`planDdb` 的 wm0/wmSagv 检查可能与原版有细微差异。
