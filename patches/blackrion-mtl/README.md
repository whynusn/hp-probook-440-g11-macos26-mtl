# blackrion/intelxe-mtl 补丁集

针对 `blackrion/intelxe-mtl`（0.1.8 源码 + MTL bring-up，分支 `mtl-bringup` 起步 → 本机分支 `mtl-smooth`）的全部本机补丁。目标设备 8086:7D55。

**每个补丁的完整故事（为什么、试过什么、数字）见 [`../../docs/journey.md`](../../docs/journey.md) 阶段 3–6；坑与判决见 [`../../docs/pitfalls.md`](../../docs/pitfalls.md)。本文件只做索引与构建。**

## 索引

| 补丁 | 目标 | commit（工作树） | 日期 | 一句话 | 状态 |
|---|---|---|---|---|---|
| [IntelXeFB-mtl-pwm-backlight.patch](IntelXeFB-mtl-pwm-backlight.patch) | `kernel/IntelXeFB` | 41dc49a | 12-28 | 440 的 MTL PWM 背光整套装进 blackrion IntelXeFB（stage3 首启亮度不可调的修复） | ✅ 日常验证 |
| [IntelXe-iGPU-surfvram.patch](IntelXe-iGPU-surfvram.patch) | `kernel/IntelXe` + `nvrm-accel` + 插件 | 5096ceb | 12-28 | iGPU surfvram（系统内存 backing），~6.6 fps 根因的修复 | ✅ 日常验证 |
| [IntelXeFB-NMXAccel-mtl-smooth.patch](IntelXeFB-NMXAccel-mtl-smooth.patch) | `IntelXeFB` + `NMXAccel` | 7b88cd6 | 12-28 | 800 ms surface wait + 光标 SAGV/transition 水位 + DDB 水位检查 | ✅ 日常验证 |
| [NVMTLDriver-surface-texture-cache.patch](NVMTLDriver-surface-texture-cache.patch) | `plugin/NVMTLDevice.m` | 68189bc | 12-28 | VRAM-backed 表面纹理强引用 LRU（WS 主线程 24% ioctl 的修复） | ✅ 验证（imports 57/s → 个位数） |
| [IntelXe-ws-prio.patch](IntelXe-ws-prio.patch) | `kernel/IntelXe` | f74c8ee | 12-29 | WindowServer 非媒体队列 GuC HIGH 优先级 | ✅ 验证（mark 5.83→4.47 ms） |
| [NMXAccel-txn-early.patch](NMXAccel-txn-early.patch) | `nvrm-accel` | a267132 + 12-30 修复 | 12-29/30 | presentcost2：事务在 arm 时完成（**挂死根因已修**：槽位 busy 保持到 flip 落地，UUID DDBF19A9） | ✅ 已启用并持久化（微改善，无冻结） |
| [NMXAccel-async-no-wait.patch](NMXAccel-async-no-wait.patch) | `nvrm-accel` | a267132 | 12-29 | presentcost2：上一帧在飞时提交立即排队 | ⬜ staged，A/B 待做 |
| [IntelXe-wslowlat.patch](IntelXe-wslowlat.patch) | `kernel/IntelXe` | d881e6c | 12-30 | WsLowLat：WS 非媒体队列强制 GuC low-latency hint + sysctl 注册修复 | ✅ 验证（mark 9.4-11.5→5.8-7.8 ms） |
| [IntelXe-sys-pool.patch](IntelXe-sys-pool.patch) | `kernel/IntelXe` | 29da2c5 | 12-30 | SysPool：释放的 16 MB 表面背对象入池复用 | ✅ 验证（大分配 -69%，`sys_pool_zero=0`） |
| [NVMTLDriver-event-queue-fold.patch](NVMTLDriver-event-queue-fold.patch) | `plugin/NVMTLEventSync.m` + Objects | 29da2c5 | 12-30 | 同队列跨 cb 的 event 等待折叠（帧分裂 1.25→1.0 part） | ✅ 部署（稳态无 event 流量，防御性） |
| — phase 5（别名渲染，未出补丁文件） | `plugin/NVMTLObjects.*` + EventSync | 待提交 | 12-30 | 合成直渲 scan-out buffer（每帧 16 MB folded copy 消失），`NVMTL_P5=1` 门控 | ✅ 部署进 SSV，**待重启 A/B**（见 journey 阶段 6） |

## 通用构建命令

内核（IntelXe / IntelXeFB）：

```sh
cd ~/.capy/work/blackrion/kernel/IntelXe
python3 build.py --sdk ~/.capy/work/build018/external/MacKernelSDK \
    --firmware ~/.capy/work/mtl-fw --output ~/.capy/work/build-mtl-bl --only IntelXe [--surfvram 2]   # 或 --only IntelXeFB
# host 测试：cd tests && c++ -std=c++17 -I.. -o /tmp/xxx xxx_test.cpp ../<src>.cpp && /tmp/xxx
```

NMXAccel（在 `nullmoth/build` 里 `build-intelxe.sh kexts`）。

NVMTL 插件（手工 clang，`-DNVMTL_DESC_DEFAULT_BUFFER=1`，**不加 RELEASE**——保留 `ANV_UFENCE=1` 与诊断）：

```sh
cd ~/.capy/work/blackrion/nullmoth && SDK="$(xcrun --show-sdk-path)" && \
xcrun --sdk "$SDK" clang -isysroot "$SDK" -arch x86_64 -mmacosx-version-min=15.0 -bundle -fobjc-arc -O1 \
  -DNVMTL_DESC_DEFAULT_BUFFER=1 -Wno-protocol -Wno-incomplete-implementation -Werror=unguarded-availability-new \
  -I$HOME/.capy/work/tests/vulkan_inc -o ~/.capy/work/build-mtl-bl/NVMTLDriver plugin/NVMTLDevice.m \
  -framework Foundation -framework Metal -framework IOSurface -framework IOKit -framework CoreFoundation
```

部署路径（都自提权，先备份）：

| 组件 | 脚本/流程 |
|---|---|
| EFI `IntelXe.kext`（内核核心） | `~/.capy/work/wslowlat-deploy.sh`；OC 路径 `/Volumes/NO NAME/EFI/OC/Kexts/` |
| `/Library` kexts + 插件 bundle | `~/.capy/work/ssv-mtl/ssv-install.sh --preflight/--apply/--uninstall`（SSV 流程，apply 后记 rollback point） |
| `/Library` 后备副本 | `~/.capy/work/evfold-deploy.sh`（SSV + NVMTLDriverLib 同步） |
| 每 boot sysctl 自动化 | `~/.capy/work/xetune-boot.sh`（LaunchDaemon 已装） |

> 插件部署后核对 UUID：`dwarfdump --uuid`（构建产物 vs `/System/Library/Extensions/NVMTLDriver.bundle`）。
