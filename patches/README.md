# 补丁总索引

仓库的全部补丁按目标组件分组。每组的 README 有详细说明；blackrion MTL 栈的修复故事见 [`../docs/journey.md`](../docs/journey.md)。

| 目录 | 目标 | 内容 | 状态 |
|---|---|---|---|
| [HybridPM/](HybridPM/README.md) | 440 0.1.7 `HybridPM.kext`（PL4 守护） | MCHBAR PL1/PL2 守护（`enforceMchFloor`，HP EC 写 17/35 W 的对抗） | ✅ 日常生效 |
| [IntelXeFB-0.1.8/](IntelXeFB-0.1.8/README.md) | 上游 0.1.8 `IntelXeFB.cpp` | 0.1.8 + 440 补丁 3-way merge（含从 0.1.7 二进制还原的 `IntelXeCursorPlan.h`） | ✅ 实机验证（后被 blackrion 栈吸收） |
| [NMXAccel/](NMXAccel/README.md) | 上游 0.1.8 `NMXAccel.kext` | MTL/LNL personality Info.plist + 800 ms surface wait 二进制 patch | ✅ 实机验证（后被 blackrion 栈吸收） |
| [blackrion-mtl/](blackrion-mtl/README.md) | blackrion 0.1.8 MTL 栈（`mtl-smooth`） | **当前日常系统的全部补丁**（10 个 patch + phase 5）：PWM 背光、iGPU surfvram、800ms/水位、纹理缓存、WSprio、WsLowLat、SysPool、event fold、presentcost2、p5 别名渲染 | ✅（个别 staged/待 A/B，见其索引表） |

## 按修复故事查补丁

- 装机阶段背光、6.6 fps → journey 阶段 3（PWM 背光、iGPU surfvram）
- 85% 错帧五根因 → journey 阶段 4（800ms wait、水位、纹理缓存等）
- 中断延迟与优先级 → journey 阶段 4–5（irqfilter、WSprio、WsLowLat）
- 恒 60 fps 的结构 → journey 阶段 5–6（event fold、SysPool、p5）
