# Sony XZ2 Compact (xz2c) VoLTE Modem Config

Magisk module that enables VoLTE on **Sony Xperia XZ2 Compact** (`xz2c`,
H8314 / H8324) running **LineageOS** or another AOSP-based ROM, and keeps the
configuration across OTA updates.

[中文说明](README.zh.md) · [Manual notes and background](docs/manual-fix.md)

> **Device:** Sony Xperia XZ2 Compact (`xz2c`)
> **ROM:** LineageOS / AOSP-based, rooted with Magisk (28+ for the Action button)
>
> Other Sony devices that use `/vendor/modemconf/<S-code>/modem.conf` should
> work the same way, but are untested.

## How it works

Sony's `ModemConfig` resolves the SIM to an S-code (e.g. `S40.2`) and stores it
in `persist.somc.cust.modem0` / `modem1`. The vendor `modem-switcher` service
then reads:

```text
/vendor/modemconf/<S-code>/modem.conf
```

The first line points to an mcfg inside the modem firmware. Stock LineageOS
vendor images do not enable VoLTE for most carriers, and `/vendor` is read-only
and replaced on every OTA, so a manual edit never survives.

The module ships:

```text
/data/adb/modules/volte_mcfg/system/vendor/modemconf/...
```

Magisk overlays this into `/vendor` on every boot, before Android services
start. `/data` survives OTA, so the override comes back automatically.

- Known S-codes that are not shipped: `post-fs-data.sh` copies `catchall.conf`
  into the module directory before the overlay is mounted; Magisk re-scans
  module files afterwards, so it applies in the same boot.
- SIMs unknown to Sony fall back to `S9999.9`, which is shipped.
- The module never writes to the vendor partition, so disabling it is a clean
  restore with no leftovers.

## Profiles

Every shipped folder and `catchall.conf` uses:

```text
mcfg_sw/generic/test/ir_all/vlvtvw/test/mcfg_sw.mbn
```

`vlvtvw` = VoLTE + video telephony + VoWiFi. This is the profile that was
verified to bring VoLTE up on this device.

| Path | Purpose |
| --- | --- |
| `S40.2` | Lebara (example) |
| `S159.1` | OneNZ (example) |
| `S9999.9` | Sony fallback for unknown SIMs |
| `catchall.conf` | generic profile for other S-codes |

## Install

1. Download `xz2c-volte.zip` from Releases.
2. Magisk app -> Modules -> Install from storage -> pick the zip.
3. Reboot.
4. Check:

```bash
adb shell getprop persist.somc.cust.modem0
adb shell su -c 'cat /vendor/modemconf/S40.2/modem.conf'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh status'
```

If VoLTE is not up yet, toggle airplane mode once, or reboot again.

## Enable / restore / apply now

### Enable and restore (reboot required)

| Entry point | Action |
| --- | --- |
| Magisk module switch | enable / disable |
| WebUI | Enable / Restore |

"Restore" disables the module (creates the `disable` flag). After a reboot,
Magisk does not mount the overlay and the stock vendor files are used.

### Apply now (no reboot)

The Magisk **Action** button (`action.sh`) is not a toggle. It runs
`ctl.sh apply` for the current SIMs and then prints the status: the config is
written into the live `/vendor` tmpfs overlay and the radio is bounced, so a
SIM inserted after boot starts working without a reboot.

The same is available as **Apply now** / **Bounce radio** in the WebUI, or from
the CLI.

### WebUI

Magisk has no built-in WebUI host. Open the module from
[KsuWebUI](https://github.com/5ec1cff/KsuWebUIStandalone) (works on Magisk) or
[MMRL WebUI X](https://github.com/MMRLApp/WebUI-X-Portable). The page shows the
module state, the mcfg path in use, the carrier configs the module ships, and the
recent log. Per-SIM lines appear only when the ROM actually exposes an S-code
(`persist.somc.cust.modem*`); some ROMs leave it empty while still loading the
config correctly. If the
host does not inject a root bridge, the page says so; use the module switch to
enable or disable and the Action button to apply now.

Requires v1.3+. v1.1 passed a function as the `ksu.exec()` callback and could
hang on "Waiting for a root WebUI host". v1.2 used the synchronous
`ksu.exec(cmd)`, but KsuWebUI's synchronous call returns only the last line, so
the status showed just `done: modem0= modem1=`. v1.3 uses the callback-by-name
form to get the full output. v1.5 drops the per-SIM lines when the ROM does not
populate `persist.somc.cust.modem*`; the config still applies.

### CLI

```bash
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh status'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh enable'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh restore'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh apply'
adb shell su -c 'sh /data/adb/modules/volte_mcfg/ctl.sh bounce'
```

`apply` writes the config into the live `/vendor` tmpfs overlay and bounces the
radio, for a SIM inserted after boot. `bounce` only toggles airplane mode.

## Other carriers

```bash
adb shell getprop persist.somc.cust.modem0
```

1. S-code already shipped -> nothing to do.
2. S-code known to Sony but not shipped -> `catchall.conf` is used automatically.
3. SIM unknown to Sony -> `S9999.9` fallback.

To use a different mcfg for one carrier, add
`magisk-volte-mcfg/system/vendor/modemconf/<S-code>/modem.conf` with the mcfg
path on the first line, then rebuild and reinstall.

## OTA

- Module files live in `/data` and survive OTA.
- Keep Magisk itself alive:
  - A/B: after the OTA, before rebooting, use Magisk -> Install -> "Install to
    inactive slot (after OTA)".
  - A-only: reflash Magisk after the OTA and before boot.
- A module that was disabled stays disabled after the update.

## Uninstall

Remove the module in the Magisk app and reboot. The vendor partition was never
modified, so nothing is left behind.

## Build

```powershell
.\build.ps1
```

Creates `xz2c-volte.zip` with `0755` scripts and `0644` data files. The zip is a
build artifact and is not committed; attach it to a GitHub Release.

## Troubleshooting

```bash
adb shell su -c 'cat /data/adb/modules/volte_mcfg/apply.log'
```

- Empty `persist.somc.cust.modem0`: `ModemConfig` has not resolved the SIM yet.
  Toggle airplane mode or reboot.
- S-code present but `/vendor/modemconf/<S-code>/modem.conf` missing: run
  `ctl.sh apply`.
- WebUI shows `No root host`: open it from KsuWebUI / WebUI X with root granted.
  Otherwise use the module switch to enable/disable, or the Action button to
  apply now.
- Still no VoLTE: this module only fixes the modem mcfg. Carrier IMS
  provisioning, local VoLTE coverage and the ROM's IMS stack still matter.

## Verified / not verified

- Verified: Sony XZ2 Compact (`xz2c`) + LineageOS, with the
  `test/ir_all/vlvtvw` profile.
- Not verified: other Sony models, other ROMs, carrier-specific mcfg profiles.

## Disclaimer

Modifying modem configuration is not risk-free. Use at your own risk and keep a
way to remove the module.

## License

[MIT](LICENSE)
