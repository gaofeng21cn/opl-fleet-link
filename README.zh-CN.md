<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/branding/opl-link-logo-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="assets/branding/opl-link-logo.png" />
    <img src="assets/branding/opl-link-logo.png" alt="OPL Fleet Link logo" width="120" />
  </picture>
</p>

<p align="center">
  <a href="./README.md">English</a> | <a href="./README.zh-CN.md"><strong>中文</strong></a>
</p>

<h1 align="center">OPL Fleet Link</h1>

<p align="center"><strong>One Person Lab 电脑端多引擎端到端加密远程宿主与 macOS 舰桥菜单栏伴侣</strong></p>
<p align="center">与 iPhone、iPad、Android 及 Web 端 <strong>OPL Link</strong> 配对互通 · Noise IK 端到端加密 · 自适应合体状态栏</p>

**OPL Fleet Link**（`gaofeng21cn/opl-fleet-link`）是 OPL Fleet 桌面舰队套件中的「电脑端节点通信站」。自 `v0.3.0` 起从 [`opl-link`](https://github.com/gaofeng21cn/opl-link) 独立拆仓，专职承载跨平台 Node.js 远程宿主 **`opl-link-host`**（`host/`）与原生 macOS 菜单栏伴侣 **`OPL Fleet Link.app`**（`Sources/OPLFleetLinkMenuBar`），将本机的 **Codex**、**Claude Code**、**Antigravity** 与 **One Person Lab App** 会话通过端到端加密通道安全暴露给手机与浏览器端 **OPL Link**。

## 三仓职责边界

| 仓库 | 核心职责 | 适用平台 |
| --- | --- | --- |
| **[`opl-fleet-link`](https://github.com/gaofeng21cn/opl-fleet-link)**（本仓） | 电脑端多 Harness 加密远程宿主（`host/`）与 macOS 菜单栏伴侣（`OPL Fleet Link.app`，舰桥槽位 `link.json`，选主权重 `60`） | macOS 13.5+（Universal 通用架构）、Linux（`host/` Node.js 24+） |
| **[`opl-link`](https://github.com/gaofeng21cn/opl-link)** | iPhone / iPad 原生客户端（`OPLLink.xcodeproj`）、Web 云工作台（`web/`）与零知识加密中继服务（`service/`） | iOS / iPadOS 17+、Web、Docker OCI |
| **[`opl-link-android`](https://github.com/gaofeng21cn/opl-link-android)** | Android 原生客户端（`base`）与可选手机本地内嵌节点（`localHost`） | Android |

## 快速开始与初次安装

### 方式一：macOS 菜单栏伴侣（推荐，零命令行）

`OPL Fleet Link.app` 支持 Apple Silicon 与 Intel 通用架构（macOS 13.5+），内置 Node.js 24 运行时，自动托管 `com.onepersonlab.link-host` 后台服务，并支持 `OPLFleetBridgeKit` 单图标自动礼让合体：

- **`v0.3.0+` 电脑端独立渠道（`OPL Fleet Link.app`）**：
  - 固定下载直链：`https://github.com/gaofeng21cn/opl-fleet-link/releases/latest/download/OPL-Fleet-Link.dmg`（校验文件：`https://github.com/gaofeng21cn/opl-fleet-link/releases/latest/download/OPL-Fleet-Link.dmg.sha256`）
  - 待本新拆仓库完成 Apple Developer ID 与公证密钥配置并发布首个 `v0.3.0` Release 后，Homebrew Tap 将同步切换至 `opl-fleet-link`。
- **当前立即可用的签名公证正式版（`v0.2.5` 平滑兼容包）**：
  在 `v0.3.0` 首个公证 DMG 发布前，macOS 用户可直接使用已公证的 `v0.2.5` 通用安装包（共用相同的 `com.onepersonlab.link-host` 服务标识与配对密钥目录，后续平滑升级无需重新配对）：

  ```sh
  brew tap gaofeng21cn/one-person-lab
  brew install --cask opl-link
  open -a "OPL Link"
  ```

  或下载 [`OPL-Link.dmg`（`v0.2.5`）](https://github.com/gaofeng21cn/opl-link/releases/download/v0.2.5/OPL-Link.dmg) 与 [`OPL-Link.dmg.sha256`](https://github.com/gaofeng21cn/opl-link/releases/download/v0.2.5/OPL-Link.dmg.sha256)，执行 `shasum -a 256 -c OPL-Link.dmg.sha256` 校验 `OK` 后拖入 `/Applications`。

### 方式二：Linux 无界面工作站 / 服务器命令行（`host/`）

适用于已安装 Node.js 24+ 的 Linux 主机、GPU 服务器或自动化节点：

```sh
npm ci --prefix host --ignore-scripts
npm run build --prefix host

# 查看本机已识别的 Codex / Claude Code / Antigravity 状态
node host/dist/cli.js status --json

# 前台运行，或安装为用户级开机自启服务（macOS LaunchAgent / Linux systemd --user）
node host/dist/cli.js start
node host/dist/cli.js service install

# 生成 120 秒一次性配对二维码与安全指纹
node host/dist/cli.js pair
```

### 方式三：macOS 本地源码构建

```sh
swift test
./Tests/sparkle-updater-contract.test.sh
./scripts/build-macos-app.sh --bundle-node auto
```

## OPL Fleet Bridge 单图标自适应合体

- **单装独立运行**：仅安装本应用时，系统菜单栏独立展示双环状态图标，内置 OPL 账号一键登录、120 秒配对二维码、分引擎独立开关与 Sparkle 2 自动更新。
- **多组件自动合体**：当同机运行 [`OPL Fleet Host`](https://github.com/gaofeng21cn/opl-fleet-host)（权重 `100`）或 [`OPL Fleet Agent`](https://github.com/gaofeng21cn/opl-fleet-agent)（权重 `80`）时，`OPL Fleet Link`（权重 `60`）向 `~/.local/state/opl-fleet/bridge/slots/link.json`（权限 `0600`）持续输出脱敏连接态并自动隐藏重复顶栏图标，融入统一 **OPL Fleet Bridge** 面板的「连接与工作台」页签；高权重进程退出后 2–3 秒内自动恢复顶栏图标接管。

## 安全边界与开源许可

所有会话均在业务请求与文件分片传输前完成绑定电脑公钥的 `Noise_IK_25519_ChaChaPoly_SHA256` 端到端加密握手，模型密钥与工作区文件始终留在你的电脑本地。采用 [Apache-2.0](LICENSE) 许可证发布，第三方声明见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
