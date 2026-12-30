# 坏帧 root cause：拖动期 CPU 读触发表面降级（2026-12-30 晚）

**用户的关键洞察**：问题不是平均帧率——是拖动中散布的"坏帧"（平均 ~53 fps 但连续拖动中夹着明显卡顿帧）。

## 测量（20ms 分辨率翻转间隙采样，20 s 连续拖动）

| 指标 | 降级开（基线） | **降级关（sv_demote=0）** |
|---|---|---|
| 拖动翻转率 | 53.6/s | **73.0/s（+36%）** |
| ≥20ms 空窗（坏帧时刻） | **127 个（12.7%，≈6 个/秒）** | **26 个（3%，-80%）** |
| 翻转间隔混合 | 8.3/16.6/25-30ms 混乱 | 8.3/16.6 为主 |
| 拖动期间 page-off | **+79 次** | **+1 次** |
| 拖动期间降级 | +12 次 | **0** |
| 丢帧/超时/迟到计数器 | 全 0 | 全 0 |

## 机制

1. 拖动窗口期间，某进程持续 CPU 读（锁）合成表面（macOS 26 的拖动相关读；后台速率 0.6/min，拖动中 ~60 倍）。
2. 每次 CPU 锁在 p4/p5 模式下触发 **page-off**（kernel 把 scan-out buffer 1:1 拷回页面，copy engine，UMA 上是本地内存拷贝、便宜）。
3. 1 秒内 ≥6 次 page-off（`debug.nmxaccel_sv_hot_n`）→ **表面降级**（`rb7f` 规则）：写者从此 **copy out**——每帧把 16 MB 内容写回 IOSurface 页面，且 mark 被拒（phase 4/p5 的 publication 退化到旧路径，p5 下每帧多一次 alias→pages 拷贝）。
4. 结果：合成 GPU 批膨胀 → CA 生产节拍抖动 → 翻转间隔在 8.3/16.6/25ms 间混乱交替 → 眼睛把长间隔帧感知为"坏帧"。

**根因**：降级规则（`rb7f`，为 B580 dGPU 设计）的经济学在 MTL UMA 上**正好反相**——dGPU 上 page-off 走 PCIe 很贵、copy out 赢；UMA 上 page-off 是本地拷贝（便宜）、copy out（每帧 16 MB）反而贵。

## 修复

`sudo sysctl -w debug.nmxaccel_sv_demote=0`（live，`debug.nmxaccel_sv_hot_n=6` 门槛不动），持久化进 tune.sh。降级计数冻结、page-off 几乎消失、翻转率 +36%。

> 观察项：剩余 26 个空窗（3%）的来源（候选：memalloc ≥1MB 剩余尖峰 ~0.9-2ms、中断 ≥33ms 尾巴 1.7%）；73/s 之后 CA 生产节拍（63-73 parts/s）成为新上限——90 fps 的下一格。
