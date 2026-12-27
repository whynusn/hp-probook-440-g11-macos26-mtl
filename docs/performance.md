# 性能测量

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
