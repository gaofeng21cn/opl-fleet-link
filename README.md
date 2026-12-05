<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/branding/opl-link-logo-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="assets/branding/opl-link-logo.png" />
    <img src="assets/branding/opl-link-logo.png" alt="OPL Fleet Link logo" width="120" />
  </picture>
</p>

<p align="center">
  <a href="./README.md"><strong>English</strong></a> | <a href="./README.zh-CN.md">中文</a>
</p>

<h1 align="center">OPL Fleet Link</h1>

<p align="center"><strong>Computer-side multi-Harness E2EE remote host and macOS menu bar companion for One Person Lab</strong></p>
<p align="center">Pairs with <strong>OPL Link</strong> on iPhone, iPad, Android, and Web · Pinned Noise IK encryption · Adaptive OPL Fleet Bridge menu bar</p>

**OPL Fleet Link** (`gaofeng21cn/opl-fleet-link`) is the computer-side communication station of the OPL Fleet suite. Extracted from [`opl-link`](https://github.com/gaofeng21cn/opl-link) starting in `v0.3.0`, it bundles the cross-platform Node.js **`opl-link-host`** daemon (`host/`) and the native macOS menu bar app **`OPL Fleet Link.app`** (`Sources/OPLFleetLinkMenuBar`), exposing your local **Codex**, **Claude Code**, **Antigravity**, and **One Person Lab App** sessions over end-to-end encrypted channels to **OPL Link** mobile and browser clients.

## Repository Boundaries

| Repository | Role | Platforms |
| --- | --- | --- |
| **[`opl-fleet-link`](https://github.com/gaofeng21cn/opl-fleet-link)** (this repo) | Computer-side multi-Harness E2EE host (`host/`) and macOS menu bar companion (`OPL Fleet Link.app`, Fleet Bridge slot `link.json`, priority `60`) | macOS 13.5+ (Universal), Linux (`host/` Node.js 24+) |
| **[`opl-link`](https://github.com/gaofeng21cn/opl-link)** | Native iPhone/iPad client (`OPLLink.xcodeproj`), Cloud Web PWA (`web/`), and zero-knowledge Relay + TURN (`service/`) | iOS / iPadOS 17+, Web, Docker OCI |
| **[`opl-link-android`](https://github.com/gaofeng21cn/opl-link-android)** | Native Android client (`base`) with optional on-device embedded host (`localHost`) | Android |

## Quick Start

### Option 1: macOS Menu Bar Companion (Recommended)

`OPL Fleet Link.app` is a universal (`arm64` + `x86_64`) macOS 13.5+ menu bar app that embeds the Node.js 24 runtime, manages the `com.onepersonlab.link-host` LaunchAgent, and participates in `OPLFleetBridgeKit` single-icon leader election:

- **`v0.3.0+` Desktop Companion Channel (`OPL Fleet Link.app`)**:
  - Fixed direct DMG: `https://github.com/gaofeng21cn/opl-fleet-link/releases/latest/download/OPL-Fleet-Link.dmg` (checksum: `https://github.com/gaofeng21cn/opl-fleet-link/releases/latest/download/OPL-Fleet-Link.dmg.sha256`)
  - Once Apple signing & notarization credentials finish provisioning on this newly split repository, the Homebrew Tap Cask cuts over from `opl-link` to `opl-fleet-link`.
- **Immediate Install Today (Transitional `v0.2.5` Signed Universal Build)**:
  Until `v0.3.0` publishes its first notarized DMG on `opl-fleet-link`, install the live notarized `v0.2.5` universal companion (sharing the same `com.onepersonlab.link-host` LaunchAgent and Noise pairing store):

  ```sh
  brew tap gaofeng21cn/one-person-lab
  brew install --cask opl-link
  open -a "OPL Link"
  ```

  Or download [`OPL-Link.dmg` (`v0.2.5`)](https://github.com/gaofeng21cn/opl-link/releases/download/v0.2.5/OPL-Link.dmg) and [`OPL-Link.dmg.sha256`](https://github.com/gaofeng21cn/opl-link/releases/download/v0.2.5/OPL-Link.dmg.sha256), verify with `shasum -a 256 -c OPL-Link.dmg.sha256`, and drag the app into `/Applications`.

### Option 2: Headless Linux / Server CLI (`host/`)

For Linux workstations, GPU nodes, or headless servers with Node.js 24+:

```sh
npm ci --prefix host --ignore-scripts
npm run build --prefix host

# Inspect detected local Harnesses (Codex / Claude Code / Antigravity)
node host/dist/cli.js status --json

# Run in foreground or install as a user service (LaunchAgent / systemd --user)
node host/dist/cli.js start
node host/dist/cli.js service install

# Print a 120-second one-time pairing QR code and Noise fingerprint
node host/dist/cli.js pair
```

### Option 3: Build `OPL Fleet Link.app` from Source on macOS

```sh
swift test
./Tests/sparkle-updater-contract.test.sh
./scripts/build-macos-app.sh --bundle-node auto
```

## Adaptive OPL Fleet Bridge Integration

- **Standalone mode**: When installed on its own, `OPL Fleet Link.app` displays its dedicated menu bar icon with one-click OPL account login, 120-second pairing QR codes, per-Harness toggles, and Sparkle 2 updates.
- **Unified Fleet Bridge mode**: When running alongside [`OPL Fleet Host`](https://github.com/gaofeng21cn/opl-fleet-host) (`priority = 100`) or [`OPL Fleet Agent`](https://github.com/gaofeng21cn/opl-fleet-agent) (`priority = 80`), `OPL Fleet Link` (`priority = 60`) publishes `~/.local/state/opl-fleet/bridge/slots/link.json` (`0600`) and automatically yields its duplicate menu bar icon into the unified **OPL Fleet Bridge** popover (`Link & Workbench` tab), reclaiming the menu bar icon within 2–3 seconds if higher-priority bridge peers exit.

## Security & License

All client sessions authenticate and encrypt end-to-end with pinned `Noise_IK_25519_ChaChaPoly_SHA256` keys before any conversation list, approval, or file chunk leaves your machine. Licensed under [Apache-2.0](LICENSE); see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
