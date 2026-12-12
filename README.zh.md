# Sony XZ2 Compact (xz2c) VoLTE Modem Config

让 **Sony Xperia XZ2 Compact**（代号 `xz2c`，型号 H8314 / H8324）在 **LineageOS**
等第三方 ROM 上启用 VoLTE，并且在每次 OTA 之后自动恢复配置，不需要再手动修改
`/vendor`。

[English](README.md) · [最初的排查记录与方案对比](docs/manual-fix.md)

> **适用设备**：Sony Xperia XZ2 Compact（`xz2c`）
> **ROM**：LineageOS / AOSP 类 ROM，需要 Magisk（建议 ≥ 28，Action 按钮需要 28+）
>
> 其他 Sony 机型如果同样使用 `/vendor/modemconf/<S-code>/modem.conf`
> 这套机制，原理上也能用，但未测试。

---

## 背景

Sony 的 `ModemConfig` 在开机时根据 SIM 的 MCC/MNC 解析出一个配置号（例如
`S40.2`），写入 `persist.somc.cust.modem0`（卡槽 1）或 `modem1`（卡槽 2）。
随后 vendor 的 `modem-switcher` 读取：

```text
/vendor/modemconf/<S-code>/modem.conf
```

第一行指定一个 mcfg 文件，交给基带加载。LineageOS 自带 vendor 里，很多运营商的
配置并不会开启 VoLTE，或者干脆没有对应目录。`/vendor` 是只读的，而且每次 OTA
都会被整体替换，所以手改必然丢失。

## 方案

Magisk 模块把配置放在：

```text
/data/adb/modules/volte_mcfg/system/vendor/modemconf/...
```

Magisk 在每次开机、Android 服务启动之前把它 overlay 到 `/vendor`。`/data` 不会
被 OTA 覆盖，所以升级之后模块会自动重新生效。

- Sony 能识别、但模块里没有的配置号：`post-fs-data.sh` 在挂载 overlay **之前**
  把 `catchall.conf` 复制到模块目录，Magisk 随后会重新扫描模块文件，因此同一次
  开机就能挂载。
- Sony 完全不认识的 SIM：`ModemConfig` 回退到 `S9999.9`，模块已内置。
- 模块**只写自己的目录**，从不修改 vendor 分区。所以停用模块就能干净地回到
  原厂配置，没有残留文件。

## 默认 mcfg

所有内置配置号都指向：

```text
mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn
```

其中 `vl` = VoLTE、`vt` = 视频通话、`vw` = VoWiFi。这是在本机上实测能开启
VoLTE 的配置，其他试过的配置没有成功，所以统一使用它。

| 路径 | 用途 |
| --- | --- |
| `S40.2` | Lebara |
| `S159.1` | OneNZ |
| `S9999.9` | Sony 对未知 SIM 的回退配置号 |
| `catchall.conf` | 其他已识别配置号的通用配置 |

## 安装

前置条件：

- 已解锁 BL 并安装 Magisk
- 能读取 `/vendor/modemconf`（不需要 remount）

步骤：

1. 在仓库的 **Releases** 页面下载 `xz2c-volte.zip`
2. Magisk App → 模块 → 从本地安装 → 选择该 zip
3. 重启
4. 验证：

```bash
adb shell getprop persist.somc.cust.modem0
adb shell su -c 'cat /vendor/modemconf/S40.2/modem.conf'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh status'
```

`persist.somc.cust.modem0` 应该是你 SIM 对应的配置号；`modem.conf` 的第一行应该
是上面的 test 路径。

装好后如果 VoLTE 还没起来，先切换一次飞行模式；仍然不行就再重启一次。

## 使用：启用 / 恢复默认 / 立即应用

### 启用与恢复默认（需要重启）

| 入口 | 操作 |
| --- | --- |
| Magisk 模块开关 | 模块卡片上的启用 / 停用 |
| WebUI | Enable / Restore |

“恢复默认”就是停用模块：生成 `disable` 标记，重启后 Magisk 不再挂载 overlay，
系统看到的就是原始 vendor 文件。WebUI 的 Restore 会要求点两次确认，避免误触。

> 因为 Magisk 只在开机时挂载/卸载 overlay，“启用”和“恢复默认”都需要重启。

### 立即应用（不用重启）

Magisk 的 **“操作”按钮**（`action.sh`）不是开关。点一下会对当前 SIM 执行
`ctl.sh apply`，然后显示状态：把配置写进当前 `/vendor` 的临时 overlay，并切换
一次飞行模式让基带重新加载。开机后才插入的 SIM 用这个最方便。

同样的操作也可以点 WebUI 的 **Apply now** / **Bounce radio**，或用命令行。

### WebUI

Magisk 本身没有 WebUI 宿主，需要安装
[KsuWebUI](https://github.com/5ec1cff/KsuWebUIStandalone)（支持 Magisk）或
[MMRL WebUI X](https://github.com/MMRLApp/WebUI-X-Portable)，然后在其中打开本模块。

页面上可以看到：

- 模块状态（Enabled / Disabled）
- 实际生效的 mcfg 路径
- 模块内置的运营商配置文件
- 最近的自检日志

只有当 ROM 真的写入了 `persist.somc.cust.modem*` 时才会显示单卡配置号；部分 ROM
一直是空值，但配置其实已经生效，所以状态页不再把空值当成错误。

按钮：**Enable VoLTE**、**Restore default**、**Apply now**、**Bounce radio**、
**Reboot**。如果宿主没有注入 root 接口，页面会给出提示并禁用按钮：启用/停用
用模块开关，立即应用用 Magisk“操作”按钮。

> WebUI 需要 v1.3 或更新。v1.1 把函数当作 `ksu.exec()` 的回调参数，部分宿主会拼出
> 非法 JS，页面停在 “Waiting for a root WebUI host”；v1.2 改用同步的
> `ksu.exec(cmd)`，但 KsuWebUI 的同步接口只返回最后一行，状态只显示
> `done: modem0= modem1=`；v1.3 改为按函数名传回调，拿完整输出。v1.5 起不再显示
> 空值的单卡行：部分 ROM 不写 `persist.somc.cust.modem*`，但配置照样生效。

### 命令行

```bash
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh status'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh enable'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh restore'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh apply'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh bounce'
```

- `apply`：开机后才插入 SIM 时使用。会把配置写进当前 `/vendor` 的临时 overlay
  并切一次飞行模式，不用重启；下次开机由正式 overlay 接管。
- `bounce`：只切换飞行模式，重新加载基带配置。

## 换运营商 / 未知运营商

先确认当前配置号：

```bash
adb shell getprop persist.somc.cust.modem0   # 卡槽 1
adb shell getprop persist.somc.cust.modem1   # 卡槽 2
```

三种情况：

1. **模块里已有该配置号**（`S40.2` / `S159.1` / `S9999.9`）：直接生效。
2. **Sony 能识别、模块里没有**（例如 `S173.1`）：自动用 `catchall.conf` 补建，
   只写模块目录，不会覆盖 ROM 自带配置。
3. **Sony 不认识这张 SIM**：`ModemConfig` 回退到 `S9999.9`，模块已包含。

如果想让某个配置号使用不同的 mcfg：

```text
magisk-volte-mcfg/system/vendor/modemconf/<S-code>/modem.conf
```

新建后第一行写 mcfg 路径，然后重新打包安装。可用的 mcfg 路径可以参考
[docs/manual-fix.md](docs/manual-fix.md)。

## OTA 注意事项

- 模块和配置都在 `/data/adb/modules`，OTA 不会删除。
- 前提是 Magisk 自身要在 OTA 后还在：
  - **A/B 机型**：OTA 装完后、重启前，用 Magisk App → 安装 →
    “安装到未使用的槽位（OTA 后）”。
  - **A-only / recovery**：OTA 完成后、重启前重新刷入 Magisk。
- 重启后模块自动生效；如果升级前模块是停用的，升级后仍然是停用状态。

## 卸载 / 完全恢复

- 在 Magisk App 里卸载模块 → 重启：`/vendor` 恢复原状。模块从未修改 vendor 分区。
- 也可以先运行 `ctl.sh restore`（或点 WebUI 的 Restore default）确认原厂表现，
  再决定是否卸载。

## 构建

Windows：

```powershell
.\build.ps1
```

会生成 `xz2c-volte.zip`。zip 内脚本和 `update-binary` 的权限是 `0755`，其余文件
是 `0644`，行尾为 LF。

`xz2c-volte.zip` 是构建产物，不提交到 git；发布时作为 GitHub Release 的附件上传。

## 目录结构

```text
.
├─ README.md                       # English（默认）
├─ README.zh.md                    # 中文
├─ LICENSE
├─ build.ps1
├─ magisk-volte-mcfg/              # 模块源码（打包进 zip）
│  ├─ module.prop
│  ├─ post-fs-data.sh              # 挂载前补配置
│  ├─ service.sh                   # 开机后处理换卡
│  ├─ ctl.sh                       # 状态 / 启用 / 恢复 / 立即应用
│  ├─ common.sh                    # 公共函数
│  ├─ action.sh                    # Magisk “操作”按钮（立即应用 + 状态）
│  ├─ customize.sh                 # 安装时设置 SELinux 标签
│  ├─ catchall.conf                # 通用 mcfg
│  ├─ webroot/index.html           # 可选 WebUI
│  ├─ system/vendor/modemconf/...  # 内置配置号
│  └─ META-INF/...                 # Magisk 安装脚本
└─ docs/
   └─ manual-fix.md                # 最初的排查记录和手工步骤
```

## 排错

- 看模块日志：

  ```bash
  adb shell su -c 'cat /data/adb/modules/volte_mcfg/apply.log'
  ```

- `persist.somc.cust.modem0` 为空：`ModemConfig` 还没解析出配置号。切换飞行模式
  或重启后再看。
- 配置号有、但 `/vendor/modemconf/<S-code>/modem.conf` 不存在：

  ```bash
  adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh apply'
  ```

- WebUI 显示 `No root host`：确认是从 KsuWebUI / WebUI X 打开，并已授予 root；
  否则启用/停用用模块开关，立即应用用 Magisk “操作”按钮。
- VoLTE 仍然不工作：本模块只负责基带 mcfg。运营商是否为这台设备开通 IMS、
  当地是否有 VoLTE 覆盖、ROM 的 IMS 实现是否完整，都会影响最终结果。

## 已验证 / 未验证

- 已验证：Sony XZ2 Compact（`xz2c`）+ LineageOS，`test/ir_all/vlvtvw` 配置可以
  开启 VoLTE。
- 未验证：其他 Sony 机型、其他 ROM、其他运营商专用 mcfg 的兼容性。

## 免责声明

修改基带 / 通信配置有一定风险，可能导致无法通话、无法上网或开机异常。请自行
评估并承担风险，操作前建议做好备份，并确保知道如何卸载 Magisk 模块。

## License

[MIT](LICENSE)
