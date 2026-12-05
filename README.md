# OPL Fleet Link

<p><strong>English</strong> | <a href="./README.zh-CN.md">中文</a></p>

Computer-side multi-Harness remote host (`host/` / `opl-link-host`) and native macOS menu bar companion (`Sources/OPLFleetLinkMenuBar` / `OPL Fleet Link.app`), pairing end-to-end encrypted (`Noise_IK_25519_ChaChaPoly_SHA256`) with **[OPL Link](https://github.com/gaofeng21cn/opl-link)** on iPhone, iPad, Android, and Web (`remote.medopl.com`).

## Architecture & Ecosystem Role

Within the three-repository OPL Link topology, `opl-fleet-link` owns all **computer-side** execution routing and desktop status bar controls:

| Component | Path | Responsibility |
| :--- | :--- | :--- |
| **Multi-Harness Remote Daemon (`opl-link-host`)** | `host/` | Cross-platform Node.js 24+ background host multiplexing local **Codex** (`codex app-server`), **Claude Code** (`~/.claude/projects` + `claude -p`), **Antigravity CLI** (`agy acp --stdio`), **Antigravity Desktop 2.0** (read-only transcript tail), and optional ACP harnesses over WebRTC DataChannel / TURN / WSS Relay (`opl_link_studio_wire.v2` slim projection, `gzip`, pagination, and chunked file transfer). |
| **macOS Menu Bar & Fleet Bridge Companion** | `Sources/OPLFleetLinkMenuBar/` | Native SwiftPM + AppKit (`NSStatusItem`) companion (`priority = 60` on `OPLFleetBridgeKit` slot `link.json`) with Sparkle 2 Ed25519 signed updates. Runs standalone when installed alone, cooperates cleanly with `One Person Lab App` (`opl-app-bridge.sock`), and yields its menu bar icon into the unified **OPL Fleet Bridge** popover (`手机远控` tab) whenever `OPL Fleet Host` (`100`) or `OPL Fleet Agent` (`80`) is active on the same Mac. |

State and credentials remain isolated on the host under `~/.opl-link-host` (`0700`/`0600`), retaining LaunchAgent `com.onepersonlab.link-host` so existing paired mobile devices continue seamlessly across upgrades.

## Installation

### macOS (`macOS 13.5+`, Universal Apple Silicon & Intel)

```bash
brew tap gaofeng21cn/one-person-lab
brew install --cask opl-fleet-link
open -a "OPL Fleet Link"
```

Or download the signed & notarized [`OPL-Fleet-Link.dmg`](https://github.com/gaofeng21cn/opl-fleet-link/releases/latest/download/OPL-Fleet-Link.dmg) and verify against `OPL-Fleet-Link.dmg.sha256`.

### Headless Linux / Server CLI (`Node.js 24+`)

```bash
git clone https://github.com/gaofeng21cn/opl-fleet-link.git
cd opl-fleet-link
npm ci --prefix host --ignore-scripts
npm run build --prefix host

node host/dist/cli.js status --json
node host/dist/cli.js start
node host/dist/cli.js service install
node host/dist/cli.js pair
```

## Development & Verification

```bash
# Node.js multi-Harness host checks & unit tests
npm ci --prefix host --ignore-scripts
npm run check --prefix host
npm test --prefix host

# Swift menu bar & Fleet Bridge slot unit tests
swift test

# Build self-contained universal OPL Fleet Link.app
./scripts/build-macos-app.sh --bundle-node auto
```

## License

[Apache-2.0](LICENSE). Upstream attributions in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
