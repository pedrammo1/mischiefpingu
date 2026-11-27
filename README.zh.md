# 🐧 MischiefPingu — 自动系统代理分支版

<div align="center">

**多内核桌面代理客户端 — Psiphon • Aether • Tor • SSTP • WireGuard • Firefox VPN • Lantern • Geph • NPV Tunnel • Fluxcore**

基于 Flutter 构建的桌面端（Windows 与 Linux）图形客户端，将 10 种抗审查代理内核整合于统一界面 —— **并默认原生内置自动系统代理（Auto System Proxy）功能**。

[![GitHub Fork](https://img.shields.io/badge/GitHub-pedrammo1/mischiefpingu-blue?logo=github)](https://github.com/pedrammo1/mischiefpingu)
[![Upstream](https://img.shields.io/badge/Upstream-FossilizedProgrammer/mischiefpingu-6e7681?logo=github)](https://github.com/FossilizedProgrammer/mischiefpingu)
[![License](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)

[فارسی](README.md) | [English](README.en.md) | **中文** | [Русский](README.ru.md)

</div>

---

## 🚀 本分支的主要改进

原版 MischiefPingu 在连接内核后仅在 `127.0.0.1` 开启本地回环代理，不会自动修改操作系统代理设置。本分支（[`pedrammo1/mischiefpingu`](https://github.com/pedrammo1/mischiefpingu)）直接在应用内部原生实现了 **Auto System Proxy（自动系统代理）**：

| 功能特性 | 原版 | 本分支 (`pedrammo1`) |
|---------|------|---------------------|
| **自动系统代理** | ❌ 无（需手动配置或使用浏览器插件） | ✅ **原生内置且默认开启**，任意内核连接成功后自动生效 |
| **Windows 支持** | ❌ 手动设置 | ✅ 自动写入注册表并通过 `dart:ffi` 调用 `WinINet` 立即刷新（无需重启浏览器） |
| **Linux (GNOME) 支持** | ❌ 手动设置 | ✅ 自动配置 `gsettings` (`org.gnome.system.proxy`) |
| **全 10 种内核支持** | 仅本地端口 | ✅ 优先使用 **HTTP** 代理；对于仅支持 SOCKS5 的内核（**Aether**、**WireGuard**）自动切换为 **SOCKS5** |
| **链式隧道智能切换** | — | ✅ 跟踪连接栈顺序，自动将系统代理指向最顶层的链式隧道 |
| **断开与退出自动清理** | — | ✅ 断开隧道或关闭程序时自动关闭系统代理，避免断网卡死 |
| **设置开关与实时状态** | — | ✅ 在 **通用设置 → System Proxy** 中提供开关与实时状态显示 |
| **应用自更新源** | 原作者仓库 | ✅ 指向本分支的 GitHub Releases (`pedrammo1/mischiefpingu`) |
| **文档语言** | EN / FA / RU / ES | ✅ 精简为 4 种语言（**波斯语 [默认]**、英文、中文、俄文） |

> **致谢：** 本项目基于 [`FossilizedProgrammer/mischiefpingu`](https://github.com/FossilizedProgrammer/mischiefpingu)，遵循 **GPL-3.0** 开源协议。

---

## ⚠️ 法律声明（Psiphon 与 Firefox VPN）

> * 本软件为 **非官方** Psiphon 客户端，与 Psiphon Inc. 无任何关联或授权关系。  
> * 本软件为 **非官方** Firefox VPN 客户端，与 Mozilla Foundation 无任何关联、赞助或背书关系。

---

## ✨ 核心功能

### 🔌 10 大内置代理内核

| 内核 | 说明 |
|------|------|
| **Psiphon** | 官方 `psiphon-tunnel-core` 与用于 CDN 前置的 SunAndLion 分支 |
| **Aether** | 支持 MASQUE / MIM / WireGuard / Gool 协议与自动端点扫描 |
| **Tor** | 集成 expert-bundle — 通过 `lyrebird` 支持 obfs4、meek、webtunnel、scramblesuit、snowflake 以及 conjure |
| **SSTP** | 由原作者开发的 SSTP 本地代理客户端 |
| **WireGuard** | 基于 wireproxy 的用户态客户端，支持 **Standard** 与 **AmneziaWG**（强抗 DPI 混淆） |
| **Firefox VPN** | Firefox 内置 **IP Protection** 客户端（`ffvpn`，基于 Mozilla VPN） |
| **Lantern** | 支持 **Radiance**（官方 Lantern v10 引擎，默认）与 **Classic** 双引擎 |
| **Geph** | 非官方 **Geph 5** 客户端（`geph5-proxy`），支持账号注册/登录与出口国家选择 |
| **NPV Tunnel** | `npv-go` 客户端 — 解密 **NPV Tunnel V2raySSH** 导出的 `.npvs` 配置并测速优选 |
| **Fluxcore** | 官方 Fluxcore 舰队客户端（`fluxcore`），支持 WireGuard / AmneziaWG / WireGuard-over-TLS 及可选多跳路由 |

### 🔗 链式隧道与诊断工具

* **链式隧道（Chained Tunnels）：** 任意已运行内核均可作为另一内核的上游跳点；开启自动系统代理后，系统流量会自动路由至最终出口隧道。
* **CDN IP 扫描器 & SNI 探测：** 内置 Cloudflare、Akamai、Fastly、Google CDN、CloudFront、Azure 预设。
* **VPN Gate 抓取 & Tor 网桥测速：** 并发 TCP/TLS 健康检测与延迟排序。
* **内核更新器 & 实时健康监控：** 支持主流内核一键更新、延迟/丢包/抖动监控与脱敏诊断报告导出。

---

## 🚀 下载与编译

### 📥 下载预编译版本（推荐）
前往 [**Releases 页面**](https://github.com/pedrammo1/mischiefpingu/releases) 下载 **Windows** (`mischiefpingu-windows-x64.zip`) 或 **Linux** (`AppImage` / `zip`) 安装包。

### 🛠️ 从源码编译

**Linux 依赖：**
```bash
sudo apt install libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev
```

**编译命令：**
```bash
flutter pub get
flutter build windows --release --no-tree-shake-icons   # Windows
flutter build linux --release --no-tree-shake-icons     # Linux (或运行 ./tool/build-linux.sh)
```

---

## 🙏 鸣谢

* [**上游项目 MischiefPingu**](https://github.com/FossilizedProgrammer/mischiefpingu) — 作者 [**FossilizedProgrammer**](https://github.com/FossilizedProgrammer)
* [**Aether**](https://github.com/CluvexStudio/Aether) · [**SunAndLion Psiphon**](https://github.com/shirokhorshid/psiphon-tunnel-core) · [**Official Psiphon**](https://github.com/Psiphon-Labs/psiphon-tunnel-core-binaries) · [**Tor Project**](https://www.torproject.org/) · [**wireproxy**](https://github.com/nwtgck/wireproxy) · [**AmneziaWG**](https://github.com/amnezia-vpn/amneziawg-go) · [**sstp-proxy**](https://github.com/FossilizedProgrammer/sstp-proxy) · [**firefox-vpn-go**](https://github.com/FossilizedProgrammer/firefox-vpn-go) · [**Lantern**](https://github.com/getlantern/lantern) · [**Geph**](https://github.com/geph-official/geph5) · [**npv-go**](https://github.com/FossilizedProgrammer/npv-go) · [**Flutter**](https://flutter.dev/)

---

## 📄 开源协议

本项目基于 **GNU General Public License v3.0** 发布，详情请参阅 [`LICENSE`](LICENSE)。
