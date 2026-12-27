# NMXAccel 0.1.8（Meteor Lake 适配）

0.1.8 官方 `NMXAccel.kext` 需要两处修改才能在 8086:7D55 上工作，和 440 的 0.1.7 版保持一致。

## 1. Info.plist：加回 MTL / LNL personality

0.1.8 官方 Info.plist 只有 BMG 的 `NMXAccel-IntelXe`（`0xe20b8086 0xe20c8086 0xe2118086 0xe2128086`）。不匹配 8086:7D55 时 NMXAccel 不加载，Metal 加速消失，WindowServer 退回软件渲染（卡顿、液态玻璃和壁纸消失）。

`Info.plist` 是 0.1.8 官方 Info.plist 加上 440 0.1.7 版里的两个 personality：

| Personality | IOPCIPrimaryMatch |
|---|---|
| `NMXAccel-IntelXe-LNL` | `0x64208086 0x64a08086 0x64b08086` |
| `NMXAccel-IntelXe-MTL` | `0x7d408086 0x7d458086 0x7d558086 0x7d608086 0x7dd58086` |

## 2. 800 ms surface wait

440 的 0.1.7 版把 `kSurfGpuWaitMs` 从 100 ms 调到 800 ms（冷启动首次液态玻璃锁屏时 GPU 管线首次编译超过 100 ms 会黑闪/未绘完图块）。0.1.8 官方二进制在文件偏移 `0x13e8c` 是 `bf 64 00 00 00`（`mov edi, 0x64`），改成 `bf 20 03 00 00`（`mov edi, 0x320`）。

`patch-800ms.py` 按唯一字节模式 `48c745b800000000488d55b8bf64000000be40420f00` 定位并替换，可重复运行（已打过会提示 already patched）。

## 应用

```sh
cp -R <0.1.8>/Library/Extensions/NMXAccel.kext NMXAccel.kext
python3 patch-800ms.py NMXAccel.kext/Contents/MacOS/NMXAccel
cp Info.plist NMXAccel.kext/Contents/Info.plist
codesign -f -s - NMXAccel.kext
```

`dist/NMXAccel.kext` 是打好补丁并签名的版本（365920 字节二进制，sha256 `f495134a…` 为未重签的补丁版；安装后重签会变）。

## 验证

```sh
kmutil showloaded | grep NMXAccel          # com.nullmoth.NMXAccel (0.1.8)
ioreg -r -c NMXAccel -d 1 -w0 | grep MetalPlugin
sysctl debug.nmxaccel_vbl_miss debug.nmxaccel_mark_timeouts
```
