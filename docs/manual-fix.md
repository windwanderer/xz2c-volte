> 这是最初的排查记录、手工操作步骤和方案对比，保留作参考。
> 日常安装和使用请看根目录的 [README](../README.zh.md)。

# 📱 Rooting Your Phone with Magisk & Configuring VoLTE

## 🔧 Step 1: Enter ADB Shell

```bash
./adb root
./adb shell
```

## 🛠️ Step 2: Run Commands in ADB Shell

Once inside the shell, execute the following:

```bash
remount /vendor            # Make /vendor writable
cd /vendor/modemconf/
mkdir S40.2		# Replace **S40.2**(Lebara) with specific code
#mkdir S159.1		# OneNZ
cd S40.2
touch modem.conf
# TRY option 1 = S9999.9
echo "mcfg_sw/generic/common/default/vl/global/mcfg_sw.mbn" > modem.conf
# OR option 2
echo "mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn" > modem.conf
```

```
remount /vendor && \
mkdir -p /vendor/modemconf/S40.2 && \
echo "mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn" > /vendor/modemconf/S40.2/modem.conf
```

## ✈️ Step 3: Toggle Flight Mode

* Enable flight mode on your phone
* Wait a few seconds
* Disable flight mode


## reference
```
mcfg_sw/generic/common/default/non_ims/a/mcfg_sw.mbn
mcfg_sw/generic/euro/a1/vlvw/aut/mcfg_sw.mbn
mcfg_sw/generic/euro/bite/non_ims/lt/mcfg_sw.mbn
mcfg_sw/generic/euro/bite/non_ims/lv/mcfg_sw.mbn
mcfg_sw/generic/euro/bouygues/vl/fr/mcfg_sw.mbn
mcfg_sw/generic/euro/bouygues/vlvw/fr/mcfg_sw.mbn
mcfg_sw/generic/euro/dna/vlvw/fin/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/non_ims/aut/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/non_ims/global/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vl/aut/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vl/hr/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vl/hu/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vl/nl/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vl/svk/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vlvw/cz/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vlvw/de/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vlvw/gr/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vlvw/hr/mcfg_sw.mbn
mcfg_sw/generic/euro/dtelekom/vlvw/pl/mcfg_sw.mbn
mcfg_sw/generic/euro/ee/vlvw/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/elisa/non_ims/est/mcfg_sw.mbn
mcfg_sw/generic/euro/elisa/vlvw/est/mcfg_sw.mbn
mcfg_sw/generic/euro/elisa/vlvw/fin/mcfg_sw.mbn
mcfg_sw/generic/euro/emt/vlvt/est/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/non_ims/aut/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/non_ims/irl/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/non_ims/it/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/non_ims/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/vlvw/aut/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/vlvw/dk/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/vlvw/swe/mcfg_sw.mbn
mcfg_sw/generic/euro/hutch/vlvw/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/ice/vl/nor/mcfg_sw.mbn
mcfg_sw/generic/euro/jazztel/non_ims/esp/mcfg_sw.mbn
mcfg_sw/generic/euro/kpn/non_ims/nl/mcfg_sw.mbn
mcfg_sw/generic/euro/kpn/vl/nl/mcfg_sw.mbn
mcfg_sw/generic/euro/kpn/vlvw/nl/mcfg_sw.mbn
mcfg_sw/generic/euro/meo/non_ims/pt/mcfg_sw.mbn
mcfg_sw/generic/euro/meteor/non_ims/irl/mcfg_sw.mbn
mcfg_sw/generic/euro/meteor/vw/irl/mcfg_sw.mbn
mcfg_sw/generic/euro/mon_tel/non_ims/mco/mcfg_sw.mbn
mcfg_sw/generic/euro/mtel/non_ims/bg/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/non_ims/fr/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/non_ims/global/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/non_ims/pl/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vl/pl/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vl/ro/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/esp/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/fr/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/fr_pp/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/lab/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/pl/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/ro/mcfg_sw.mbn
mcfg_sw/generic/euro/orange/vlvw/svk/mcfg_sw.mbn
mcfg_sw/generic/euro/pelephon/non_ims/il/mcfg_sw.mbn
mcfg_sw/generic/euro/pelephon/vlvw/il/mcfg_sw.mbn
mcfg_sw/generic/euro/play/vlvw/pl/mcfg_sw.mbn
mcfg_sw/generic/euro/play/vw/pl/mcfg_sw.mbn
mcfg_sw/generic/euro/post/vl/lu/mcfg_sw.mbn
mcfg_sw/generic/euro/proximus/non_ims/bel/mcfg_sw.mbn
mcfg_sw/generic/euro/proximus/vl/bel/mcfg_sw.mbn
mcfg_sw/generic/euro/proximus/vlvt/bel/mcfg_sw.mbn
mcfg_sw/generic/euro/salt/vw/ch/mcfg_sw.mbn
mcfg_sw/generic/euro/sfr/vl/fr/mcfg_sw.mbn
mcfg_sw/generic/euro/sfr/vlvw/fr/mcfg_sw.mbn
mcfg_sw/generic/euro/sky/vw/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/sunrise/vlvw/ch/mcfg_sw.mbn
mcfg_sw/generic/euro/swisscom/vlvw/ch/mcfg_sw.mbn
mcfg_sw/generic/euro/tdc/vlvw/dk/mcfg_sw.mbn
mcfg_sw/generic/euro/tef_o2/non_ims/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/tef_o2/vl/cz/mcfg_sw.mbn
mcfg_sw/generic/euro/tef_o2/vlvtvw/de/mcfg_sw.mbn
mcfg_sw/generic/euro/tef_o2/vlvw/de/mcfg_sw.mbn
mcfg_sw/generic/euro/tef_o2/vlvw/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/tef_o2/vlvw/uk_lab/mcfg_sw.mbn
mcfg_sw/generic/euro/tele2/vl/nl/mcfg_sw.mbn
mcfg_sw/generic/euro/tele2/vl/swe/mcfg_sw.mbn
mcfg_sw/generic/euro/tele2/vlvw/swe/mcfg_sw.mbn
mcfg_sw/generic/euro/telenor/vl/bg/mcfg_sw.mbn
mcfg_sw/generic/euro/telenor/vl/hu/mcfg_sw.mbn
mcfg_sw/generic/euro/telenor/vlvw/dk/mcfg_sw.mbn
mcfg_sw/generic/euro/telenor/vlvw/nor/mcfg_sw.mbn
mcfg_sw/generic/euro/telenor/vlvw/swe/mcfg_sw.mbn
mcfg_sw/generic/euro/telia/vl/dk/mcfg_sw.mbn
mcfg_sw/generic/euro/telia/vl/lt/mcfg_sw.mbn
mcfg_sw/generic/euro/telia/vlvw/dk/mcfg_sw.mbn
mcfg_sw/generic/euro/telia/vlvw/fin/mcfg_sw.mbn
mcfg_sw/generic/euro/telia/vlvw/nor/mcfg_sw.mbn
mcfg_sw/generic/euro/telia/vlvw/swe/mcfg_sw.mbn
mcfg_sw/generic/euro/tim/vl/it/mcfg_sw.mbn
mcfg_sw/generic/euro/turkcell/non_ims/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/turkcell/vl/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/turkcell/vlvw/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/turktele/vl/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/vipnet/non_ims/hr/mcfg_sw.mbn
mcfg_sw/generic/euro/vipnet/vl/hr/mcfg_sw.mbn
mcfg_sw/generic/euro/virgin/non_ims/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/cz/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/global/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/hu/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/it/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/ro/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/non_ims/uk/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vl/esp/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vl/irl/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vl/it/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vl/pt/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vl/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vlvw/cz/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vlvw/de/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vlvw/de_pp/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vlvw/nl/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vlvw/tr/mcfg_sw.mbn
mcfg_sw/generic/euro/vodafone/vlvw/uk/mcfg_sw.mbn
mcfg_sw/generic/japan/docomo/vlvt/jp/mcfg_sw.mbn
mcfg_sw/generic/row/3macau/vl/mo/mcfg_sw.mbn
mcfg_sw/generic/row/3macau/vlvt/mo/mcfg_sw.mbn
mcfg_sw/generic/row/airtel/vlvt/in/mcfg_sw.mbn
mcfg_sw/generic/row/ais/vlvtvw/th/mcfg_sw.mbn
mcfg_sw/generic/row/apt/vlvw/tw/mcfg_sw.mbn
mcfg_sw/generic/row/att/non_ims/us/mcfg_sw.mbn
mcfg_sw/generic/row/canada/non_ims/ca/mcfg_sw.mbn
mcfg_sw/generic/row/cellc/vw/za/mcfg_sw.mbn
mcfg_sw/generic/row/cht/vl/tw/mcfg_sw.mbn
mcfg_sw/generic/row/cht/vlvw/tw/mcfg_sw.mbn
mcfg_sw/generic/row/claro/non_ims/br/mcfg_sw.mbn
mcfg_sw/generic/row/claro/non_ims/co/mcfg_sw.mbn
mcfg_sw/generic/row/claro/non_ims/global/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vl/cl/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vlvtvw/co/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vlvtvw/pe/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vlvw/ar/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vlvw/cl/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vlvw/pe/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vw/ar/mcfg_sw.mbn
mcfg_sw/generic/row/claro/vw/br/mcfg_sw.mbn
mcfg_sw/generic/row/cmhk/vlvtvw/hk/mcfg_sw.mbn
mcfg_sw/generic/row/csl/vlvtvw/hk/mcfg_sw.mbn
mcfg_sw/generic/row/ct/vl/cn/mcfg_sw.mbn
mcfg_sw/generic/row/ctm/vlvt/mo/mcfg_sw.mbn
mcfg_sw/generic/row/cu/vl/cn/mcfg_sw.mbn
mcfg_sw/generic/row/dtac/vlvtvw/th/mcfg_sw.mbn
mcfg_sw/generic/row/du/vl/ae/mcfg_sw.mbn
mcfg_sw/generic/row/entel/vl/pe/mcfg_sw.mbn
mcfg_sw/generic/row/entel/vlvw/cl/mcfg_sw.mbn
mcfg_sw/generic/row/etisalat/vl/ae/mcfg_sw.mbn
mcfg_sw/generic/row/etisalat/vlvw/ae/mcfg_sw.mbn
mcfg_sw/generic/row/fet/vlvw/tw/mcfg_sw.mbn
mcfg_sw/generic/row/hutch/vlvtvw/hk/mcfg_sw.mbn
mcfg_sw/generic/row/kt/vlvt/kr/mcfg_sw.mbn
mcfg_sw/generic/row/lguplus/vlvt/kr/mcfg_sw.mbn
mcfg_sw/generic/row/m1/vlvw/sg/mcfg_sw.mbn
mcfg_sw/generic/row/megafon/vlvw/ru/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/non_ims/global/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vl/cl/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vl/co/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vl/ec/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vl/mx/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vl/pe/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvt/co/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvt/pe/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvtvw/ar/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvtvw/pe/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvw/ar/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvw/cl/mcfg_sw.mbn
mcfg_sw/generic/row/movistar/vlvw/co/mcfg_sw.mbn
mcfg_sw/generic/row/mtn/vlvw/za/mcfg_sw.mbn
mcfg_sw/generic/row/mtn/vw/za/mcfg_sw.mbn
mcfg_sw/generic/row/mts/vlvtvw/ru/mcfg_sw.mbn
mcfg_sw/generic/row/mts/vlvw/ru/mcfg_sw.mbn
mcfg_sw/generic/row/optus/vl/au/mcfg_sw.mbn
mcfg_sw/generic/row/pccw/vlvtvw/hk/mcfg_sw.mbn
mcfg_sw/generic/row/rel_com/vlvt/in/mcfg_sw.mbn
mcfg_sw/generic/row/rel_jio/vlvtvw/in/mcfg_sw.mbn
mcfg_sw/generic/row/singtel/vlvw/sg/mcfg_sw.mbn
mcfg_sw/generic/row/skt/vlvt/kr/mcfg_sw.mbn
mcfg_sw/generic/row/smart/vl/ph/mcfg_sw.mbn
mcfg_sw/generic/row/smartone/vlvtvw/hk/mcfg_sw.mbn
mcfg_sw/generic/row/starhub/vlvw/sg/mcfg_sw.mbn
mcfg_sw/generic/row/stc/vl/sa/mcfg_sw.mbn
mcfg_sw/generic/row/stc/vlvtvw/sa/mcfg_sw.mbn
mcfg_sw/generic/row/telcel/non_ims/mx/mcfg_sw.mbn
mcfg_sw/generic/row/telcel/vl/mx/mcfg_sw.mbn
mcfg_sw/generic/row/telcel/vlvtvw/mx/mcfg_sw.mbn
mcfg_sw/generic/row/tele2/vl/ru/mcfg_sw.mbn
mcfg_sw/generic/row/telkom/vlvtvw/za/mcfg_sw.mbn
mcfg_sw/generic/row/tim/vlvw/br/mcfg_sw.mbn
mcfg_sw/generic/row/tmobile/non_ims/us/mcfg_sw.mbn
mcfg_sw/generic/row/tmobile/vl/us/mcfg_sw.mbn
mcfg_sw/generic/row/tmobile/vlvw/us/mcfg_sw.mbn
mcfg_sw/generic/row/truemove/vlvtvw/th/mcfg_sw.mbn
mcfg_sw/generic/row/tstar/vl/tw/mcfg_sw.mbn
mcfg_sw/generic/row/twm/vl/tw/mcfg_sw.mbn
mcfg_sw/generic/row/verizon/vl/us/mcfg_sw.mbn
mcfg_sw/generic/row/vha/vlvt/au/mcfg_sw.mbn
mcfg_sw/generic/row/viettel/vl/vn/mcfg_sw.mbn
mcfg_sw/generic/row/vivo/non_ims/br/mcfg_sw.mbn
mcfg_sw/generic/row/vivo/vl/br/mcfg_sw.mbn
mcfg_sw/generic/row/vodacom/vlvw/za/mcfg_sw.mbn
mcfg_sw/generic/row/vodafone/vl/in/mcfg_sw.mbn
mcfg_sw/generic/row/vtron/vlvt/ca/mcfg_sw.mbn
mcfg_sw/generic/row/vtron/vlvtvw/ca/mcfg_sw.mbn
mcfg_sw/generic/test/d256only/non_ims/test/mcfg_sw.mbn
mcfg_sw/generic/test/d256u64/non_ims/test/mcfg_sw.mbn
mcfg_sw/generic/test/gteb/vlvtvw/test/mcfg_sw.mbn
mcfg_sw/generic/test/ir51_92/vlvtvw/gte/mcfg_sw.mbn
mcfg_sw/generic/test/ir51_92/vlvw/test/mcfg_sw.mbn
mcfg_sw/generic/test/ir92/vl/test/mcfg_sw.mbn
mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn
mcfg_sw/generic/test/ta/vlvt/a/mcfg_sw.mbn
mcfg_sw/generic/test/ta/vlvt/ads/mcfg_sw.mbn
```

---

# 🔁 让 VoLTE 配置在每次 LineageOS 更新后自动生效

## 原理

Sony 的 `ModemConfig`（系统应用）开机时读取 SIM 的 MCC/MNC，查出对应的配置号（如 `S40.2`），写入 `persist.somc.cust.modem0`；随后 vendor 的 `modem-switcher` 读取 `/vendor/modemconf/<配置号>/modem.conf` 第一行，把对应的 `mcfg_sw.mbn` 配置给调制解调器。

OTA 会覆盖 `vendor` 分区，所以手写的 `modem.conf` 会丢；`/data` 不会被 OTA 覆盖。

配置号由 Sony 内置的 `service_provider_sim_configs.xml` 按 SIM 的 MCC/MNC（以及可选的 GID1/IMSI/SP）决定；SIM 不在表里时，`ModemConfig` 会回退到 `S9999.9`。

## 可选方案对比

| 方案 | OTA 后自动恢复 | 无感程度 | 说明 |
| --- | --- | --- | --- |
| **Magisk 模块 overlay（本目录方案，推荐）** | ✅ | 完全无感 | 文件放在 `/data/adb/modules/<id>/system/vendor/...`，Magisk 每次开机在 Android 服务启动前映射到 `/vendor`。 |
| Magisk 模块 + `service.sh` 兜底 | ✅ | 完全无感 | 在 overlay 基础上开机自检；换卡/换 SIM 时把配置补进模块并尝试写入当前 `/vendor`，必要时自动切换飞行模式。不修改 vendor 分区。本目录已包含。 |
| `/data/adb/service.d` 或 `post-fs-data.d` 脚本 | ✅ | 无感 | 不打包模块，开机脚本复制/bind mount 文件；更“手工”，不好分发。 |
| `addon.d` 生存脚本 | ⚠️ 取决于 OTA 方式 | 无感 | 在 OTA 安装过程中执行，把文件写回新 vendor；A/B 设备上对 vendor 动态分区的支持不稳定。 |
| 每次更新后手动 remount / 卡刷 | ❌ | 需要操作 | 就是上面的原始步骤，每次 OTA 后重做。 |
| 自己编译 LineageOS，把 modemconf 放进 vendor | ✅ | 完全无感 | 最干净，但需要编译环境和设备树改动。 |

## 已生成的文件

- `magisk-volte-mcfg/`：模块源码
  - `S40.2`（Lebara）、`S159.1`（OneNZ）：指向 `mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn`
  - `S9999.9`（未知 SIM 回退）：同样指向 `mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn`
  - `catchall.conf`：其他已识别但模块里没有对应文件夹的配置号使用的通用配置（默认同 S9999.9）
  - `post-fs-data.sh` / `service.sh`：为任意配置号自动补文件（只写模块目录，不动 vendor）
  - `ctl.sh` / `common.sh`：状态查看、启用、恢复默认、立即应用、切换飞行模式
  - `action.sh`：Magisk 模块卡片上的“操作”按钮（立即应用 + 查看状态）
  - `webroot/index.html`：WebUI（KsuWebUI / MMRL WebUI X 打开）
- `xz2c-volte.zip`：可直接安装的模块包
- `build.ps1`：重新打包脚本

## 安装（一次性）

1. 确认 Magisk 已安装并工作。
2. Magisk App → 模块 → 从本地安装 → 选择 `xz2c-volte.zip` → 重启。
3. 重启后验证：

```bash
adb shell su -c 'cat /vendor/modemconf/S40.2/modem.conf'
adb shell getprop persist.somc.cust.modem0
```

`persist.somc.cust.modem0` 应等于你的配置号（默认 `S40.2`）。也可以在 WebUI 或 root shell 里运行 `ctl.sh status` 查看模块状态和最近一次自检日志。也可以直接点模块卡片上的“操作”按钮，它会先应用配置再显示状态。

4. 如果装好后 VoLTE 还没起来，切换一次飞行模式（或再重启一次）。之后每次 OTA 都不需要再操作。

## 启用 / 恢复默认 / 立即应用

启用和恢复默认由模块开关或 WebUI 控制，都需要重启：

1. **Magisk 模块开关**：模块卡片上的启用/停用开关。关掉 = 恢复系统原始配置，打开 = 使用 test 配置。需要重启生效。
2. **WebUI**（`webroot/index.html`）：Magisk 本身没有 WebUI 宿主，需要装
   [KsuWebUI](https://github.com/5ec1cff/KsuWebUIStandalone)（支持 Magisk）或
   [MMRL WebUI X](https://github.com/MMRLApp/WebUI-X-Portable)，然后在其中打开本模块。
   页面上能看到模块状态、两个卡槽的配置号和实际 mcfg 路径、最近日志，并提供
   **Enable VoLTE / Restore default / Apply now / Bounce radio / Reboot** 按钮。

   WebUI 是可选功能。如果宿主 App 没能注入 root 接口，页面会显示
   “No root host” 并把按钮禁用；这时启用/停用用模块开关，立即应用用
   Magisk 的“操作”按钮。另外要确认 zip 已安装**并重启过**，
   `/data/adb/modules/volte_mcfg/webroot` 才会存在。

**Magisk“操作”按钮**（`action.sh`）不是开关：点一下会对当前 SIM 执行 `apply`
并显示状态，适合开机后才插入的 SIM，不用重启（会切换一次飞行模式）。

> “启用”和“恢复默认”都要重启才生效，因为 Magisk 只在开机时挂载/卸载 overlay。
> 恢复默认按钮需要点两次确认，之后可以直接点页面上的 Reboot。
>
> 恢复默认之所以能“真正还原”，是因为模块从不修改 vendor 分区：所有配置都在
> `/data/adb/modules/volte_mcfg/` 里，停用模块后系统看到的就是原始文件。

也可以在 root shell 里手动执行：

```bash
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh status'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh enable'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh restore'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh apply'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh bounce'
```

`apply` 用于开机后才插入的 SIM：会把配置写进当前的 `/vendor/modemconf` 临时
overlay 并切换一次飞行模式，不用重启；下次开机后由正式 overlay 接管。

### WebUI 排错

- 一定要从 KsuWebUI / WebUI X 里打开这个模块的页面，不要用文件管理器或浏览器
  直接打开，否则没有 `window.ksu` 这个 root 接口。
- 请用 v1.3 及以上。v1.1 的页面用函数作为 `ksu.exec()` 的回调参数，某些宿主会把
  它拼成非法 JS，于是页面一直停在 “Waiting for a root WebUI host”，状态显示
  Unknown。v1.2 改用同步的 `ksu.exec(cmd)`，但 KsuWebUI 的同步接口只返回最后
  一行，状态只显示 `done: modem0= modem1=`。v1.3 按函数名传回调，拿到完整输出。
- v1.5 起状态页不再显示空值的 SIM 行。部分 ROM 不会写
  `persist.somc.cust.modem*`，日志里会出现 `modem0= modem1=`，但配置照样生效；
  现在只列出内置的运营商配置和实际使用的 mcfg 路径。
- 如果仍然显示 “No root host”，启用/停用用模块开关，立即应用用 Magisk 的
  “操作”按钮。

## 换运营商 / 其他运营商 / 未知 SIM

### 先确认配置号

```bash
adb shell getprop persist.somc.cust.modem0   # 卡槽 1
adb shell getprop persist.somc.cust.modem1   # 卡槽 2
```

也可以用 Sony 的 ModemConfig 通知查看当前 SIM 解析到的 `Sxxxx.x`。

### 三种情况

1. **模块里已有的配置号**：`S40.2`、`S159.1`、`S9999.9` → 直接用 overlay，完全自动。
2. **Sony 能识别、但模块里没有的配置号**（例如 `S173.1`）：
   - 手动方式：新建 `magisk-volte-mcfg/system/vendor/modemconf/S173.1/modem.conf`，内容复制 `catchall.conf`，重新打包安装。
   - 自动方式：`post-fs-data.sh` 会在挂载 overlay 之前，把 `catchall.conf` 复制到模块目录下的 `system/vendor/modemconf/S173.1/`。Magisk 随后会重新扫描模块文件，所以同一次开机就能挂载；全程不写 vendor 分区。如果换了 SIM，`service.sh` 会在开机后补配置并尝试立即生效，必要时切换一次飞行模式。
3. **Sony 完全不认识的 SIM**：`ModemConfig` 会回退到 `S9999.9`，模块已包含该文件夹（同样用实测能开 VoLTE 的 test 配置），自动生效。

两个卡槽都会处理（`persist.somc.cust.modem0/1`）。

### mcfg 路径怎么选

- `mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn`：`vlvtvw` = VoLTE + VT + VoWiFi，是实测能开启 VoLTE 的配置；模块里所有配置号（`S40.2`、`S159.1`、`S9999.9`、`catchall`）默认都用它。
- `mcfg_sw/generic/common/default/vl/global/mcfg_sw.mbn`：全局通用配置；实测在这台设备/这张卡上不能开启 VoLTE，所以不再作为默认。
- `mcfg_sw/generic/<区域>/<运营商>/...`：运营商专用配置；只有在你实测确认能开启 VoLTE 时才换用。

如果以后测出某个运营商专用配置更合适，只改对应文件夹的 `modem.conf` 即可，其他配置号继续用 test。

### 每个运营商用不同的 mcfg

- 直接改对应文件夹里的 `modem.conf` 第一行，例如 `S40.2` 用一个配置、`S159.1` 用另一个。
- 其他未知配置号统一走 `catchall.conf`。
- 改完运行 `./build.ps1` 重新打包，再在 Magisk App 里覆盖安装，重启。
- 参考上面的 mcfg 列表；不确定时先用 `mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn`，或者 `mcfg_sw/generic/common/default/vl/global/mcfg_sw.mbn`。

> 自动补写只在目标配置不存在时进行，不会覆盖 ROM 自带的运营商配置；而且只写模块目录，停用模块即可完全回到原始状态。如果要覆盖某个配置号，把它的文件夹加进模块即可（overlay 优先级更高）。

## OTA 注意事项

- 模块和配置都在 `/data/adb/modules/`，OTA 不会删；模块本身会自动恢复 overlay。
- 前提是 **Magisk 自身要在 OTA 后还在**：
  - A/B 机型：LineageOS 更新器装完后，先去 Magisk App → 安装 → “安装到未使用的槽位（OTA 后）”，再重启。
  - A-only / recovery 方式：OTA 完成后、重启前重新刷入 Magisk。
- 只要 Magisk 回来了，下次开机模块就自动生效，不需要再碰 `/vendor`。

## 重新打包

```powershell
.\build.ps1
```
