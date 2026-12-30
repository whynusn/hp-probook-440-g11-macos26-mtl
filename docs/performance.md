# 性能测量

> 时间线与每项干预的前后数字见 [`journey.md`](journey.md)；测量工具与读法见 [`diagnostics.md`](diagnostics.md)。本文件按测量主题归档。

测量时间：2026-12-27 晚 ~ 2026-12-28 凌晨。机器：HP ProBook 440 G11，Core Ultra 5 125H，Arc 8086:7D55，2560×1600 @ 120 Hz HiDPI，macOS 26.7。

## 1. 错帧 / 出帧（`debug.nmxaccel_vbl_miss` / `vbl_due` / `flips`）

| 状态 | 窗口 | vbl_miss | vbl_due | 错帧率 | flips | 备注 |
|---|---|---|---|---|---|---|
| 0.1.7 栈（440） | 10 s | +107 | +711 | 15% | +872（87 fps） | WindowServer 43.2%，Capy Helper 46.1%+22.3%，WebKit 11.0% |
| 0.1.8 栈（修好 MTL personality 后） | 20 s | +229 | +1228 | 18% | +1467（73 fps） | WindowServer ~47%，Capy Helper 63.3%+29.7% |

> 两次测量时用户活动不同（0.1.8 时 Capy 应用在渲染长对话），数字只能作参考。

## 2. present 各阶段（`debug.nmxaccel_present_us`）

0.1.8 栈稳定后（累计平均，单位 µs）：

```
gap  n 75949 avg 26118 max 15417888
take n 75950 avg 9
mark n 75949 avg 6400 max 801147      ← 等 GPU 工作
l2   n 75945 avg 5
flip n 75946 avg 5015 max 16658       ← armed → 面板看到（等 vblank）
finish n 75946 avg 4
total n 75949 avg 11445 max 808480    ← present → 完成
```

- 每帧 GPU 工作约 4.6–7.7 ms，等 vblank 约 5–6.5 ms，合计 11–15 ms → 约 74 fps 上限。
- 120 Hz 帧预算 8.3 ms，GPU 工作 + present 路径超过预算 → 18% 错帧。
- `mark` 最大值 801 ms 对应 800 ms surface wait 超时（`debug.nmxaccel_mark_timeouts` 8 次，集中在首启编译风暴）。

## 3. 着色器编译（`NullMoth: fc spec:` 与 `com.apple.renderbox:error`）

开机后（0.1.8 首次启动）：

- 管线构建 168 次，合计 **138.3 s**，min 0.50 s，中位 **0.78 s**，p90 1.13 s，max 1.47 s。
- 翻译器（AIR → SPIR-V）单着色器 55–534 ms；其余约 200–300 ms 为 SPIR-V → Intel ISA。
- 最近一小时：109 miss / 259 hit；`~/Library/Caches/nvmtl/aircache` 新增约 7400 个文件；`/Library/GPUBundles/nvmtl/spvcache` 10 个文件全是 0.1.8 新 hash（`sha256-c3aaddbd…`）。
- 典型一次冷面板切换（Focus，5.08 s）：8 个 shader miss，`building pipeline primitive_image took 0.79 s`、`primitive_gradient 0.77 s`、`primitive_image 0.68 s` 等。

## 4. 系统设置面板切换（ExtensionKit session 0→1 到 3→4）

| 面板 | 首次（冷） | 再次（热） |
|---|---|---|
| Focus | 5080 ms | 1089 ms → 321 ms |
| Keyboard | 3306 ms | — |
| Apple ID | 1068 ms | — |
| General | 901 ms | — |
| Control Center | 837 ms | 534 ms |
| Wi-Fi | 625 ms | 402 ms |
| Sound | 655 ms | 385 ms |
| Battery | 506 ms | 388 ms |
| Bluetooth | 379 ms | 88 ms / 66 ms |
| Network | — | 84 ms / 276 ms |
| Print & Scan | 737 ms | 182 ms |
| Trackpad | 486 ms | 193 ms |
| Touch ID | 477 ms | 207 ms |
| Wallet | 705 ms | 224 ms |

热切换中位约 200 ms；冷切换 300–1100 ms（着色器编译时 3–5 s）。

## 5. GPU 频率 / 功耗

- `debug.intelxe.sensors`：act 1950–2200 MHz，req 2200，RP0 2200，RPn 800，throttle `0x0d000100`（PL4 间歇；log PL4|PL1|PL2）。
- `debug.intelxe.disp_boost_stats`：misses_needed 1，floor_mhz 2200，lease_ms 200，grants 808，renewals 16841，boosted_ms 1320410。
- 16 线程负载（HybridPM MCHBAR 守护 + tune.sh 后）：package 39.7 W，P 核 4229 MHz，92 °C，`debug.hybridpm.limits` 显示 `OTHER MAX_TURBO`。

## 6. 复现命令

```sh
# 错帧/出帧（10 秒）
a=$(sysctl -n debug.nmxaccel_vbl_miss); b=$(sysctl -n debug.nmxaccel_vbl_due); c=$(sysctl -n debug.nmxaccel_flips)
sleep 10
echo "vbl_miss +$(( $(sysctl -n debug.nmxaccel_vbl_miss) - a )) / due +$(( $(sysctl -n debug.nmxaccel_vbl_due) - b )) flips +$(( $(sysctl -n debug.nmxaccel_flips) - c ))"

sysctl debug.nmxaccel_present_us debug.nmxaccel_mark_timeouts debug.nmxaccel_mark_wait_max_us
sysctl debug.intelxe.sensors debug.intelxe.disp_boost_stats debug.intelxe.stats
sysctl debug.hybridpm.limits debug.hybridpm.pl1_mw debug.hybridpm.pl2_mw

# 着色器编译统计
log show --last 60m --style compact 2>/dev/null | grep -E 'building pipeline .* took [0-9.]+ seconds' | \
  sed -E 's/.*took ([0-9.]+) seconds.*/\1/' | sort -n | \
  awk '{a[NR]=$1; s+=$1} END {print "count", NR, "sum", s, "median", a[int(NR/2)+1], "max", a[NR]}'
```

## 7. blackrion 0.1.8 MTL 栈（2026-12-28 21:09 起）

重启后（stage3b 之前，NMXAccel 仍是 100 ms wait、插件仍是 classic descriptor model、translator 被重签成 `8970f84a…` 导致 spvcache 失效）：

- 冷缓存阶段：`debug.nmxaccel_mark_timeouts=347`（旧栈 8 次）、`mark_wait_max_us=101126`、`mark avg 19728 µs`、`flip avg 4332 µs`、`total avg 24093 µs`、`vbl_miss 17098/20123`（85%）、`flips 21315`（~30 fps）；用户看到展开控制中心/拖窗口时画面跳动。
- 热缓存后（21:25，Capy 应用重负载：WebKit GPU 329% CPU、Capy Helper 139%、WindowServer 43%）：`mark avg 17530 µs`、`flip avg 4295 µs`、`total avg 21859 µs`、`vbl_miss 62115/72583`（86%）、`flips 76416`（25.8 Hz）、`mark_timeouts 384`。
- GPU 频率：cool 档 `slpc_max=1200`、`slpc_min=800`，`debug.intelxe.sensors: act 1200 MHz, req 1200 MHz, RP0 2200, RPn 800`。
- adaptive display boost（cool，`slpc_profile=0`、`disp_boost=1`、`disp_boost_adapt=1`、`disp_boost_mhz=0`、`disp_boost_ms=200`、`disp_boost_idle_ms=400`）：`steps 1000/1100/1200`、`a_grants 33`、`a_renewals 694`、`stepups 62`、`ineffective 31`、`held 20630`、`holdfails 16`、`step0_ms 6747 step1_ms 6565 step2_ms 17626`、`a_boosted_ms 30939`——boost 升到 1200 仍清不掉错帧，随后 hold-off。
- surfvram（21:25）：`surfvram 2 (budget 2048 MB): 166 backings, 225 MB; adopted 9882, refused 0; imports 55347, misses 311; dirty 58421 (failed 2292); page-offs 361, page-ons 0, scan-out page-offs 10, copy failures 0 (timeouts 0), 1269252 us copying`；`tile4: layout cap 1 (VRAM2 reader pid 202); VRAM2 imports 55347, layout refusals 0; live Tile4 backings 0`。
- `debug.intelxefb_pacing`：120.001 Hz、flips 25.755 Hz、late 0；`vbl client 0 NMXDisplayPipe on 221419 calls (74.6 Hz)`。

**2026-12-28 22:05 stage3c（等重启验证）**：800 ms surface wait、descriptor-buffer 默认模型、官方 translator（复用 163 个 spvcache）、adaptive display boost 上限 RP0（cool 档 `disp_boost_max_mhz=2200`）、光标 SAGV/DDB 水位。重启后按 `docs/mtl-kernel-0.1.8.md` 末尾的清单验证。

## 8. 完成 GPU 工作的中断延迟（dispatchlat / presentcost，2026-12-29）

两个上游自带的诊断把 mark（present 等 GPU 完成）~11.7 ms 的构成拆开：

```sh
# 1) 逐 pass GPU 计时（插件自带，passtime）：放一个 root 的标记文件，400 个 pass 内把每 pass 的 GPU 时间
#    （GPU 时间戳，BOTTOM_OF_PIPE）写到该进程自己的 TMPDIR：
sudo rm -f /tmp/nvmtl-passtime-request /tmp/nvmtl-passtime-*.log
sudo touch /tmp/nvmtl-passtime-request     # 6 秒后自己删掉（diagnostic 每次检查时收 1 个）
sleep 6
# 结果在 $TMPDIR/nvmtl-passtime-<pid>.log（WindowServer 的经 /tmp/nvmtl-passtime-<pid>.log）
#   行：cb <n> pass <i> <WxH> fmt <f> gpu_us <g> gap_us <g2> fs <fragSPIRV FNV1a hash>…
```

实测（00:04）：Capy GPU 进程每帧 ~1.1 ms（1728x1280 全帧 pass 1.0–1.1 ms + 一批 25–30 µs 小 pass）；WindowServer 每帧 5–13 个 pass 共 0.95–1.4 ms（2560x1600 合成 0.4–0.9 ms；1898x1390 缩放窗口两 pass 1–7.5 ms 只在动画时出现；`gap_us` 全程 ~0，pass 之间没有空隙）。

```sh
# 2) 内核 jobtime（job 各阶段，RING_TIMESTAMP；GT 要保持醒着，读数才可靠）：
sudo sysctl -w debug.intelxe.fw_hold=1 debug.intelxe.jobtime=1; sleep 6
sysctl debug.intelxe.jobtime_stats
sudo sysctl -w debug.intelxe.jobtime=0 debug.intelxe.fw_hold=0
```

实测（00:08，845 job）：`exec->guc 16.7 µs、guc->ring start 225 µs、invalidate 1.4 µs、batch 1886 µs、end flush 1.0 µs、->irq handled 10630 µs (max 752 ms)、irq->waiter 609 µs`——**batch 本身只有 1.9 ms，中断路径平均 10.6 ms**。mark 等的就是这个完成事件，所以帧周期的大头不在 GPU 计算。

对策（本机已启用，见 TODO.md 2.6）：NVRAM `intelxe-irqfilter=1`（filter source，重启生效）+ `debug.intelxe.irq_wake=1`（过滤程序直接唤醒等待者）+ `debug.intelxe.sync_spin_us=200`（等待先自旋 200 µs；10 s 实测 1730 等待 149 次命中）+ `debug.intelxefb_flip_first=1`（VBL 先完成在飞 flip）；后三项由 `/Library/Application Support/IntelXePower/tune.sh` 每 120 s 重设并在重启后自动恢复。
