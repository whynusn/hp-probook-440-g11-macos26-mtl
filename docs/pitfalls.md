# 坑与修复速查表

按域分组的所有坑：**症状 → 根因 → 修复 → 状态**。时间线与完整过程见 [`journey.md`](journey.md)（每条坑的编号 `{J-n}` 指向 journey 的对应叙述）。

## 1. 硬件 / 固件 / EC

| 坑 | 症状 | 根因 | 修复 | 状态 |
|---|---|---|---|---|
| GPU 频率封顶 | act 长期 1450 MHz，RP0 却是 2200 | 440 `tune.sh` 的防 PL4 保守值（`slpc_max 1450`）+ NVRAM `intelxe-gpu-max-mhz=1450` | `slpc_max 2200`、删 NVRAM 行 | ✅ 修复 |
| CPU 功耗压不上来 | 只写 MSR 0x610（32/64 W）无效 | 实际生效的是 MSR 0x610 与 **MCHBAR 0x59A0 的较低者**；HP EC 每次开机/S0ix 唤醒写 17/35 W 进 0x59A0 | HybridPM `enforceMchFloor()`：MCHBAR 页改可写映射，节流守护 | ✅ 修复 |
| PL4 间歇限频 | throttle `0x0d000100` | HP EC 的 PL4 109 W 守护 + 唤醒锁 | HybridPM 原有 PL4 守护（MSR 0x601 floor） | ✅ 已有 |
| 内核启动冻死 | ApplePS2Controller 后确定性冻死 | 装机期多因素（XHCI-unsupported、UEFIGraphicsFB、ACPI 范围） | 第 14 轮对齐 440 装机配置 | ✅ 修复（装机期） |
| `_CRS` MMIO 倒挂 | 4G 以上 MMIO 窗口（SA NVS M64B/M64L）倒挂 | BIOS ACPI 表 | 静态 `_CRS` 补丁 | ✅ 修复（装机期） |
| 换 kext 后首启卡 HP logo | verbose 都不出 | 换 kext 后首启的**偶发**固件/OC 问题（kext 无法影响内核启动前） | 先等 10 分钟再断电；改 EFI 前留 `.prev` 备份 | ⚠️ 偶发，有预案 |

## 2. 内核 kext（IntelXe / IntelXeFB / NMXAccel）

| 坑 | 症状 | 根因 | 修复 | 状态 |
|---|---|---|---|---|
| NMXAccel 不加载 | 卡顿、液态玻璃和壁纸消失、WS 316% CPU 软件渲染 | 0.1.8 官方 Info.plist 只有 BMG PCI ID，不匹配 7D55 → NMXAccel 不加载 | Info.plist 加回 MTL/LNL personality + 重签 + 重建 AuxKC | ✅ 修复 |
| surface 撕裂/窗口跳动 | 冷缓存时 100–800 ms 一帧，100 ms 超时把未写完的 scan-out buffer 翻上屏 | blackrion 源码 `kSurfGpuWaitMs=100`（官方 release 是 800） | 改 800 + `debug.nmxaccel_surf_wait_ms` 注册 | ✅ 修复 |
| 85% 错帧 / ~30 fps | 拖窗口、控制中心展开跳动 | 下面四项叠加（wait 100 ms、spvcache 失效、descriptor 模型、boost 钳制、光标水位） | 见各条 | ✅ 修复 |
| 着色器缓存全失效 | 重启后冷缓存编译风暴（`mark_timeouts` 347 次） | **重签 translator** 改变了 sha256 → 163 条 spvcache key 全变 | 换回官方原文件（不重签） | ✅ 修复；**规矩：永不重签 translator** |
| display boost 清不掉错帧 | `ineffective 31 / held 20630` → hold-off | cool 档 `slpc_max=1200` 把 boost 钳死 | 新增 `debug.intelxe.disp_boost_max_mhz`（boost 自己的上限 RP0 2200） | ✅ 修复 |
| 光标 plane 水位缺失 | 光标下内容偶发异常 | UMA 光标 plane 的 `CUR_WM_SAGV/TRANS`、`CUR_WM1..5` 未写 | IntelXeFB 补写 + 缩 DDB 前的水位检查 | ✅ 修复 |
| WebKit 沙盒进程无 Metal | Safari/Clash GPU 进程 200% CPU 软件渲染 | 沙盒 `deny(1) file-map-executable /Library/GPUBundles/...` | 插件进系统卷 SSV 快照，`/Library` 副本改名 | ✅ 修复 |
| 完成中断延迟 10–17 ms | mark 大（等 GPU 完成） | WS 被排除在 GuC low-latency hint 外（上游防 CAT error 的历史决定）+ env 到不了 WS | WsLowLat 内核强制 + sysctl | ✅ 修复 |
| ~25% 帧分裂成双 part | mark 均值被抬高，恒 60 fps | Metal event 等待在事件未 signal 时分裂命令缓冲；同队列已提交 cb 的等待也被分裂 | 队列级 promise 注册表折叠（`cb10978`） | ✅ 部署 |
| 每帧 16 MB folded copy | present 批时间 1.2 ms 里 0.5–1 ms、~48 MB 内存流量 | WS 合成渲染进 IOSurface image 后同提交拷贝进 scan-out buffer | phase 5：合成直渲 scan-out 别名 image | ✅ 部署，待重启验证 |
| spvcache / aircache 冷启动慢 | 首编 0.5–1.5 s、面板冷切 3–5 s | CPU 翻译层固有（AIR→SPIR-V→Intel ISA），缓存 key 带驱动 hash 与 specialization constants | 结构性上限，靠复用官方缓存缓解 | ➖ 固有 |
| `MEMORY_CAT_ERROR` / GT 复位 | 开 hint 后 6 次运行 3 次 CAT error（上游 2026-11-09 记录） | 上游因此把系统 UI 排除出 hint | WsLowLat 部署后未见复发（观察中） | 👀 观察 |
| MPS 管线编译 SIGABRT | Spotlight/mediaanalysisd `MTLReportFailure` 崩溃 | 0.1.8 用户态插件/翻译器独立问题（0.1.7 栈同样出现） | 未修 | ⬜ 未修 |
| 完成中断大尾巴的假象 | `->irq handled` 直方图双峰，≥33ms 占 4–8% | jtCollect 全局单时间戳的测量伪影（稀疏作业的完成被下一个无关中断记账） | 知道即可，读数时别误判 | 📖 已解释 |

## 3. 插件 / 用户态（NVMTLDriver / Mesa / conf）

| 坑 | 症状 | 根因 | 修复 | 状态 |
|---|---|---|---|---|
| iGPU surfvram 关闭 → 6.6 fps | 每个 surface 走系统内存上传 | 上游把 iGPU 强制 `gSurfVram=0`；`isDgfx` 门 | blackrion `mtl-uma-surfvram` + 本机 `--surfvram 2` | ✅ 修复 |
| 纹理重复包装 | WS 主线程 24% 卡在 surfvram import ioctl | WS 每帧重新包装同一批 IOSurface，插件只缓存私有镜像 | 强引用 LRU 16 条 | ✅ 修复（imports 57/s → 个位数） |
| **sparse 纹理翻车** | `iconservicesagent` 每开机 100% CPU 循环 5–15 分钟 | 翻译器拒绝 `sparse_color::resident()` shader，CoreImage 无限重试 | 从 conf 移除 `NVMTL_SPARSE_*` | ✅ 修复；**测试全过 ≠ 真实负载无坑** |
| `sys_pool_zero=1`（默认）更慢 | 池命中 100% 但 memalloc 占比不降反平 | WC 内存上 bzero+flush 16 MB ~20 ms，比 Fresh 分配（6–9 ms）还贵 | `sys_pool_zero=0`（xetune-boot.sh 每 boot 设） | ✅ 修复（大分配 -69%） |
| `debug.nmxaccel_txn_early=1` | **挂死 WindowServer**（自旋 64% CPU） | 第一版把事务完成与槽位释放都放在 arm——SkyLight 呈现循环失去背压，无限重呈现 | **已修复**：事务在 arm 完成，槽位 busy 保持到 flip 落地（完成回调只做簿记） | ✅ 修复（12-30 晚），已启用+持久化 |
| `debug.nmxaccel_async_no_wait=1` | 生产端解锁；与 txn_early 配对（深度 2 队列 + 丢弃） | 12-30 晚开 + 持久化 | ✅ 组合在用 |
| **拖动期坏帧** | 平均 ~53 fps 但散布坏帧（20 s 拖动 127 个 ≥20ms 空窗）；拖动期 page-off ×79、降级 ×12 | **降级规则（rb7f）的经济学在 UMA 上反相**：page-off 本地拷贝很便宜，降级却让写者每帧 copy out 16 MB + mark 被拒 | `debug.nmxaccel_sv_demote=0`：空窗 127→26（-80%）、翻转 53.6→73.0/s | ✅ 修复（详见 badframes.md） |
| CASyncFix | WS CPU 45→166%、mark 5→14 ms | 取消背压后 WS 空转 | 禁用（文件保留） | ✅ 撤销 |
| `launchctl setenv` 到不了 WS | 用户态 env 旋钮对 WS 无效 | WS 由系统 launchd 启动，环境来源不同 | 走 `nvrm610.conf`（插件读）或内核侧 | ✅ 有规矩了 |
| SYSCTL 只定义不注册 | `debug.intelxe.ws_prio` 旋钮不存在 | 本库不用 section 注册，每个 oid 要手写 `sysctl_register_oid()` | WsLowLat 补里补注册 | ✅ 修复 |
| METAL4 不启用 | `mtl4_e2e` 2 FAIL（跨队列 event wait、counter heap resolve） | 上游能力未稳 | opt-in 保持关 | ⬜ 观望 |
| FENCE_SPIN 无收益 | p50 68.9 vs 69.0 µs | 提交侧不是瓶颈 | 不开 | ➖ 已判决 |

## 4. 部署 / 回滚 / 测量操作

| 坑 | 症状 | 规矩 | 状态 |
|---|---|---|---|
| EFI 注入 kext 的路径 | `IntelXe.kext` 不在 AuxKC，是 OC 从 ESP 注入 | 换装：`wslowlat-deploy.sh`（自提权）；OC 路径在 `/Volumes/NO NAME/EFI/OC/`（不在卷根） | 📖 流程 |
| 非 root 挂 ESP 被拒 | storagekitd "uid 501 skipping EFI partition" | 脚本内 `exec sudo bash` 自提权 | 📖 流程 |
| SSV 系统卷写入 | 直接 mount 系统卷写会被拒 | `ssv-install.sh --apply`（写卷 + bless 新快照）；回退 `--uninstall`（回到最后一个 sealed 快照）；**apply 后记 rollback point** | 📖 流程 |
| 0.1.7 回滚目标 | 新栈出问题时 | `xe-mtl.sh rollback --apply` + 重启 | 📖 流程 |
| 换 EFI kext 的备份 | 首启卡 logo 时无法快速恢复 | `.prev` 备份留在 ESP | 📖 流程 |
| conf 是 supported 旋钮通道 | env 变量在 release 插件里会被遗忘 | 设置走 `/Library/GPUBundles/nvmtl/nvrm610.conf`（`NVMTL_*` 前缀；ANV 直读 env 的用 LaunchAgent） | 📖 流程 |
| 测量被 Capy 污染 | Capy 自身跑重活时测流畅度，数字失真 | 测量窗口避开 Capy 重负载；用 `mtlat2/mtlat3` 等独立测量 | 📖 流程 |
| 无人值守的旋钮恢复 | 手动 sysctl 不跨重启 | `xetune-boot.sh` LaunchDaemon 每 boot 设 jobtime/fw_hold/schedcensus 旗标 + `sys_pool_zero=0` | ✅ 已自动化 |

## 5. 判决过、不再做的方向（免得重复试）

| 方向 | 为什么不做 |
|---|---|
| wsprio=0（关 HIGH 优先级） | A/B 无收益：exec→guc 305 vs 321 µs，ring start 反而更差 → 优先级已饱和 |
| RC6=0 | 与 mark 无关（7.2 vs 7.8 ms，噪声内）；只影响中断尾巴分布 |
| direct submission 对稀疏提交 | 省的是提交侧，app 完成侧本来不慢 |
| `sync_spin_us` 200→2000 | mark 无变化（等待侧自旋不是瓶颈） |
| dirty-mark 批量化 | 改 Mesa→kext 三层、EFI 风险、收益 +1–2 fps，性价比不成立 |
| 中断批量化再优化 | waiter 侧 30895 次 fallback 唤醒只有 40 次真丢（0.1%），等待方健康 |
| sparse textures | 测试全过但真实负载翻车（图标重建循环），收益未知代价明确 |
| WindowServer descriptor-buffer 模型 | `anv_AllocateDescriptorSets` 只占 0.7%，重启 WS 会结束 GUI 会话 |
| CASyncFix | 实测负优化 |
| ~~txn_early=1~~ | ✅ 翻案（12-30）：挂死根因已修（槽位 busy 保持到 flip 落地），现 =1 稳定运行 |
| raw VkDeviceMemory 池化（12-31） | staging 内存的页在分配后被内核 import 到 IOSurface，池化复用让新 surface 拿到带死 surface 页绑定的 memory：gpu/submit 7.6→29.4 ms（4 倍）。安全池化只在 heap-texture 层或 Mesa allocator 内 |
| NVMTL_BG_XLATE=0（12-31） | 后台投机翻译改按需同步：WebKit 等重度 Metal 进程持续卡 13-22 ms/新 shader 函数，空闲 53→24 flips；开机风暴是分钟级、这个是全天候 → 不值得 |
| compute dispatch 触发 fetch taint-all（12-31） | cs_reach 把任何 compute dispatch 当"写内存"→ 全进程 fetch 逐三角拆分（draw 12 倍）。修复：dispatch 是独立 encoder item、barrier 本就排序它，只 taint 当前绑定 buffer（ae1a5ac）。一杆见分晓指标 = HITCH-SUM 的 cmd.draw 绝对数 |
| 部署版本记账（12-31） | apply 会重签 staging 副本：build 产物 sha ≠ staging sha ≠ marker sha，三者都"正确"。核对只做"系统卷 vs staging"逐文件对比，别拿 build sha 当期望值 |
| WS watchdog 击杀现场解读（12-31） | stackshot：TH_RUN on-core + 用户态 CPU 烧满 = 忙死（重计算）不是锁死；"7 次 checkin/270s"是服务级账本、跨重启累计（进程 processUptime 才 40s）；SecurityAgent turnstile 阻塞在 WS 上 = 登录栈反复重启的证据 |
| /tmp 里的运维脚本要落盘（12-31） | txn-watch.sh 只存 /tmp，重启即丢且无副本；持久工具一律放 ~/.capy/work 并提交 |
| 修复版未过差分校验就观察全局现象（12-31） | 台前调度闪烁归因新 translator 只是假设（taint 同时段活跃）；先回滚止损，重部署前用真实巨输入差分校验 |
