# OPL Fleet Link

<p><a href="./README.md">English</a> | <strong>中文</strong></p>

电脑端多智能体远程宿主守护进程（`host/` / `opl-link-host`）与原生 macOS 菜单栏伴侣（`Sources/OPLFleetLinkMenuBar` / `OPL Fleet Link.app`），通过端到端加密协议（`Noise_IK_25519_ChaChaPoly_SHA256`）与 iPhone、iPad、Android 及网页端（`remote.medopl.com`）的 **[OPL Link](https://github.com/gaofeng21cn/opl-link)** 安全配对与协同。

## 架构定位与职责边界

在 OPL Link 三仓协同拓扑中，`opl-fleet-link` 专职承载全部**电脑端（Computer-side）**执行路由与桌面状态栏控制：

| 组件 | 路径 | 核心职责 |
| :--- | :--- | :--- |
| **多 Harness 远程宿主守护进程（`opl-link-host`）** | `host/` | 跨平台 Node.js 24+ 后台守护进程，统一复用本机 **Codex**（`codex app-server`）、**Claude Code**（`~/.claude/projects` + `claude -p`）、**Antigravity CLI**（`agy acp --stdio`）、**Antigravity Desktop 2.0**（只读会话记录追踪）及可选 ACP 智能体，基于 WebRTC DataChannel / TURN / WSS Relay 提供 `opl_link_studio_wire.v2` 精简投影、`gzip` 压缩、分页拉取与分块文件传输。 |
| **macOS 菜单栏与统一舰桥伴侣** | `Sources/OPLFleetLinkMenuBar/` | 原生 SwiftPM + AppKit（`NSStatusItem`）菜单栏应用（接入 `OPLFleetBridgeKit` 槽位 `link.json`，选主权重 `60`），内置 Sparkle 2 Ed25519 签名热更新。单装时独立常驻状态栏，与 `One Person Lab App`（`opl-app-bridge.sock`）平滑协作；当同机运行 `OPL Fleet Host`（权重 `100`）或 `OPL Fleet Agent`（权重 `80`）时自动收敛自身图标，并入统一 **OPL Fleet Bridge** 弹窗的 `手机远控` 标签页。 |

宿主状态与配对密钥隔离保存在本机 `~/.opl-link-host`（权限 `0700`/`0600`），沿用 LaunchAgent 标识符 `com.onepersonlab.link-host`，确保已配对移动设备跨版本无感续接。

## 安装方式

### macOS（`macOS 13.5+`，Apple Silicon 与 Intel 通用包）

```bash
brew tap gaofeng21cn/one-person-lab
brew install --cask opl-fleet-link
open -a "OPL Fleet Link"
```

也可直接下载经 Apple Developer ID 签名与公证的 [`OPL-Fleet-Link.dmg`](https://github.com/gaofeng21cn/opl-fleet-link/releases/latest/download/OPL-Fleet-Link.dmg)，并对照 `OPL-Fleet-Link.dmg.sha256` 校验完整性。

### 无头 Linux / 服务器 CLI（`Node.js 24+`）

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

## 本地开发与验证

```bash
# Node.js 多 Harness 宿主静态检查与单元测试
npm ci --prefix host --ignore-scripts
npm run check --prefix host
npm test --prefix host

# Swift 菜单栏与 Fleet Bridge 槽位单元测试
swift test

# 构建内置 Node 运行时的通用架构 OPL Fleet Link.app
./scripts/build-macos-app.sh --bundle-node auto
```

## 开源许可

采用 [Apache-2.0](LICENSE) 许可证发布；上游致谢与第三方许可说明见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
