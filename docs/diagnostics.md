# 测量手册：工具、命令与读法

流畅度工作用到的全部诊断工具。时间线数字见 [`journey.md`](journey.md)，当前基线见 [`status.md`](status.md)。

> 通用注意：① Capy 自身跑重活会污染流畅度测量，测量窗口避开；② `debug.*` sysctl 写操作需 root 且**不跨重启**（`xetune-boot.sh` 已自动化一部分）；③ kext 的 IOLog 不进统一日志，走各自文件。

## 1. present 各阶段（NMXAccel）

```sh
sysctl debug.nmxaccel_present_us        # gap/take/mark/l2/flip/finish/total 各阶段累计均值（µs）
sudo sysctl -w debug.nmxaccel_present_us=0   # root 写 0 清零，重新累计
sysctl debug.nmxaccel_mark_timeouts debug.nmxaccel_mark_wait_max_us
```

**读法**：`mark` = WS 等 GPU 完成（等的是完成中断路径，不是 GPU 计算）；`flip` = armed→面板（等 vblank，均值≈半刷新周期属正常）；`gap` = 帧间隔，恒 16.73 ms 表示锁 60 fps。120 Hz 帧预算 8.3 ms：present 全程 > 预算 → 恒 60 fps。

## 2. 错帧 / 出帧

```sh
a=$(sysctl -n debug.nmxaccel_vbl_miss); b=$(sysctl -n debug.nmxaccel_vbl_due); c=$(sysctl -n debug.nmxaccel_flips)
sleep 10
echo "vbl_miss +$(( $(sysctl -n debug.nmxaccel_vbl_miss) - a )) / due +$(( $(sysctl -n debug.nmxaccel_vbl_due) - b )) flips +$(( $(sysctl -n debug.nmxaccel_flips) - c ))"
sysctl debug.intelxefb_pacing debug.intelxefb_vrrinfo   # pacing: 120 Hz 是否锁定 vblank、late 计数
```

## 3. 逐 pass GPU 计时（passtime，插件自带）

```sh
sudo rm -f /tmp/nvmtl-passtime-request /tmp/nvmtl-passtime-*.log
sudo touch /tmp/nvmtl-passtime-request     # 6 秒后自删
sleep 6
# 结果：$TMPDIR/nvmtl-passtime-<pid>.log（WS 的在 /tmp/nvmtl-passtime-<pid>.log）
#   行：cb <n> pass <i> <WxH> fmt <f> gpu_us <g> gap_us <g2> fs <hash>…
```

**读法**：回答「GPU 工作量到底多大」（12-29 结论：WS 每帧 5–13 pass 共 0.95–1.4 ms——很小）。

## 4. 内核逐 job 计时（jobtime）

```sh
sudo sysctl -w debug.intelxe.jobtime=1 debug.intelxe.fw_hold=1; sleep 6
sysctl debug.intelxe.jobtime_stats
sudo sysctl -w debug.intelxe.jobtime=0 debug.intelxe.fw_hold=0
```

**读法**：`exec->guc`（提交入队）、`guc->ring start`（GuC 调度到开始执行）、`batch`（执行）、`->irq handled`（批结束→中断被处理——**读数含 jtCollect 测量伪影**：全局单时间戳，稀疏作业的完成常被下一个无关中断记账，别直接当真实等待）、`irq->waiter`（中断→等待者被唤醒；irqfilter 后 ~21 µs）、`->irq handled` 尾部有七桶直方图与 force 队列计数。GT 要保持醒着，读数才可靠。

## 5. SCHEDCENSUS（WS 提交/队列统计）

```sh
sudo touch /tmp/nvmtl-schedcensus     # 旗标文件：root 建，开启
# 读 /tmp/nvmtl.log 的 SCHEDCENSUS 3 秒行：
#   parts/s、per-part fence 等待、worker 墙钟占比、g79 events: waitsplit/waitqfold/waitheld/qreg
sudo rm /tmp/nvmtl-schedcensus        # 关闭
```

**读法**：parts/s ÷ fps = parts/帧（1.25 → 有帧分裂）；fence 等待占 worker 墙钟比例 = GPU 批链的大小；waitqfold 计数看折叠是否生效。

## 6. HITCH-SUM（帧时间去分解，NVMTL_HITCH_MS）

`nvrm610.conf` 设 `NVMTL_HITCH_MS=1`（conf 注入，**WS 重启后生效**），`/tmp/nvmtl.log` 出现 HITCH-SUM 行：各成分毫秒与占比（memalloc.vram、SURFFOLD、gpu 批等）。

**读法**：干预前后的占比对比是主要证据链（如 SysPool：大分配 7.6–8.5 ms → 2.36 ms、占比 15.4% → 5–8.7%）。

## 7. SysPool / surfvram / 表面缓存（IntelXe）

```sh
sysctl debug.intelxe.sys_pool_stats    # hits/gives（复用率）、池内项数与字节、淘汰数
sudo sysctl debug.intelxe.sys_pool_zero    # 1=入池时 bzero+flush（WC 上比 Fresh 分配还贵！保持 0）
sysctl debug.intelxe.surfvram_stats    # backings/adopted/imports（纹理 LRU 后 imports 应在个位数）/page-offs
```

## 8. App 侧延迟（mtlat2/mtlat3，机内工具）

`~/.capy/work/mtlat2.m` / `mtlat3.m`：独立测量进程的 present 延迟（不依赖 WS 日志）。用于 WsLowLat/SysPool 前后对比（mark/total/gap）。

## 9. WS 主线程采样

```sh
sample 202 2 -file /tmp/ws-sample.txt    # 然后分析忙采样分布
```

**用法**：定位 CPU 大头（24% surfvram ioctl → 纹理缓存；8.5% present 事务 ioctl → async 路径）。

## 10. 自动化（xetune-boot.sh）

`~/.capy/work/xetune-boot.sh` + `com.whynu.xetune.plist`（LaunchDaemon 已装）：每 boot 自动 `jobtime=1`、`fw_hold=1`、schedcensus 旗标、`sys_pool_zero=0`。看当前生效值：

```sh
sysctl debug.intelxe.jobtime debug.intelxe.fw_hold debug.intelxe.sys_pool_zero
```

## 11. 日志文件位置

| 文件 | 内容 |
|---|---|
| `/tmp/nvmtl.log` | WS 插件日志：SCHEDCENSUS、HITCH-SUM、phase 4 summary、p5 行、scan-out 行 |
| `$TMPDIR/nvmtl-passtime-<pid>.log` | passtime 结果 |
| `~/.capy/work/jobtime.txt` 等 | 历史 jobtime 抓取（时间线证据） |

## 12. 典型验证流程（一次干预的 A/B）

1. 改 conf/部署 → 重启。
2. 确认日志出现新版本的启动行（如 `p5: ... (NVMTL_P5=1)`）。
3. 清零 `debug.nmxaccel_present_us` → 跑固定负载（同一段操作）→ 读各阶段。
4. HITCH-SUM / SCHEDCENSUS 对比干预前。
5. 记录进 journey + 仓库 README/patches 索引。
