# 🐧 MischiefPingu — Auto System Proxy Fork

<div align="center">

**Multi-core client — Psiphon • Aether • Tor • SSTP • WireGuard • Firefox VPN • Lantern • Geph • NPV Tunnel • Fluxcore**

A Flutter GUI for desktop (Windows and Linux) that unifies 10 censorship-circumvention cores in one clean interface — **now with native, built-in Auto System Proxy enabled by default**.

[![GitHub Fork](https://img.shields.io/badge/GitHub-pedrammo1/mischiefpingu-blue?logo=github)](https://github.com/pedrammo1/mischiefpingu)
[![Upstream](https://img.shields.io/badge/Upstream-FossilizedProgrammer/mischiefpingu-6e7681?logo=github)](https://github.com/FossilizedProgrammer/mischiefpingu)
[![License](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)

[فارسی](README.md) | **English** | [中文](README.zh.md) | [Русский](README.ru.md)

</div>

---

## 🚀 What's Different in This Fork

In upstream MischiefPingu, connecting any engine only opens local loopback proxies on `127.0.0.1` without configuring OS-wide proxy settings. This fork ([`pedrammo1/mischiefpingu`](https://github.com/pedrammo1/mischiefpingu)) adds native **Auto System Proxy** directly inside the Flutter desktop app:

| Feature | Upstream | This Fork (`pedrammo1`) |
|---------|----------|-------------------------|
| **Auto System Proxy** | ❌ Not included (manual setup / browser extension required) | ✅ **Built-in & enabled by default** whenever any core connects |
| **Windows Integration** | ❌ Manual | ✅ Updates `HKCU\...\Internet Settings` + instant `WinINet` refresh via `dart:ffi` (no browser restart needed) |
| **Linux Integration (GNOME)** | ❌ Manual | ✅ Configures `gsettings` (`org.gnome.system.proxy`) automatically |
| **All 10 Cores Supported** | Local loopback only | ✅ Prefers **HTTP** proxy; automatically falls back to **SOCKS5** for SOCKS-only cores (**Aether**, **WireGuard**) |
| **Chained Tunnels Priority** | — | ✅ Tracks connection order so the top-level chained tunnel automatically becomes the active OS proxy |
| **Safe Auto-Cleanup** | — | ✅ Automatically disables OS system proxy on disconnect or app exit so internet never gets stuck |
| **Settings UI & Live Status** | — | ✅ Toggle switch & live status badge (`Engine (127.0.0.1:port)`) under **General Settings → System Proxy** |
| **Self-Updater Target** | Upstream repo | ✅ Checks & downloads releases from this fork (`pedrammo1/mischiefpingu`) |
| **Documentation** | EN / FA / RU / ES | ✅ Rewritten in 4 languages (**Persian [Default]**, English, Chinese, Russian) |

> **Credit:** All core architecture, UI, and engine integrations are the work of [`FossilizedProgrammer/mischiefpingu`](https://github.com/FossilizedProgrammer/mischiefpingu), licensed under **GPL-3.0**.

---

## ⚠️ Legal Notice Regarding Psiphon

> This is an **unofficial** Psiphon client and has no affiliation with or endorsement from Psiphon Inc.  
> The name "Psiphon" and the official Psiphon core are trademarks of Psiphon Inc.

---

## ⚠️ Legal Notice Regarding Firefox VPN

> This is an **unofficial** Firefox VPN client and has no affiliation with or endorsement from Firefox / Mozilla.  
> "Firefox" and "Mozilla" are trademarks of the Mozilla Foundation. This project is not sponsored, supported, or endorsed by Mozilla and is not an official Mozilla product.

---

## ✨ Features

### 🔌 10 Connectable Cores

| Core | Description |
|------|-------------|
| **Psiphon** | Official `psiphon-tunnel-core` binary along with the SunAndLion fork for CDN fronting |
| **Aether** | MASQUE / MIM / WireGuard / Gool protocols with automatic endpoint scanning |
| **Tor** | expert-bundle integration — obfs4, meek, webtunnel, scramblesuit and snowflake via `lyrebird`, plus conjure (`conjure-client`) |
| **SSTP** | SSTP proxy client developed by the upstream author |
| **WireGuard** | Userspace client based on wireproxy with **Standard** (wireguard-go) and **AmneziaWG** (obfuscated for heavy censorship) |
| **Firefox VPN** | Built-in **IP Protection** client (`ffvpn`, powered by Mozilla VPN) — signs in with Firefox Account and exposes SOCKS5/HTTP |
| **Lantern** | **Radiance** (`lantern-radiance`, Lantern v10 engine — default) and **Classic** (`lantern`) with local SOCKS5/HTTP proxy |
| **Geph** | Unofficial **Geph 5** client (`geph5-proxy`) — sign-up/login, free/Premium exit selection, local SOCKS5/HTTP proxy |
| **NPV Tunnel** | `npv-go` client — decrypts `.npvs` exports from **NPV Tunnel V2raySSH** Android app, probes latency, connects to fastest live server |
| **Fluxcore** | Official Fluxcore fleet client (`fluxcore`) — discovers signed gateways, WireGuard / AmneziaWG / WireGuard-over-TLS, optional multi-hop |

---

### 🔗 Chained Tunnels

Any running core can serve as the upstream hop for another core (started automatically if not already running). With Auto System Proxy enabled, the OS proxy automatically follows the final chained tunnel:

| Tunnel | Can ride on |
|--------|-------------|
| **Tor** | Aether · Psiphon · SSTP · WireGuard · Firefox VPN · Lantern · Geph · NPV · manual proxy |
| **Psiphon** | Tor · SSTP · WireGuard · Firefox VPN · Lantern · Geph · NPV · manual proxy |
| **SSTP** | Aether · Psiphon · Tor · WireGuard · Firefox VPN · Lantern · Geph · NPV · manual proxy |
| **Firefox VPN** | Aether · Psiphon · Tor · SSTP · WireGuard · Lantern · Geph · NPV · manual proxy |
| **Lantern** | Aether · Psiphon · Tor · SSTP · WireGuard · Firefox VPN · Geph · NPV · manual proxy |
| **Geph** | Aether · Psiphon · Tor · SSTP · WireGuard · Firefox VPN · Lantern · NPV · manual proxy |

---

### 🛠️ Additional Capabilities

- **Aether Adaptive Profiles:** Adaptive, Patchy signal, Strict network, and Manual modes with last-working endpoint memory
- **CDN IP Scanner & SNI Scout:** Presets for Cloudflare, Akamai, Fastly, Google CDN, CloudFront, Azure + parallel TLS checks
- **VPN Gate Fetcher & Tor Bridge Scanner:** Parallel TCP/TLS health probing and latency ranking
- **Built-in Core Updater:** Updates binaries for Aether, Tor, Psiphon, SunAndLion, SSTP, wireproxy/AmneziaWG, Firefox VPN, Lantern, and NPV
- **Live Telemetry:** Tunnel health (latency, packet loss, jitter), background internet quality monitor, and redacted diagnostics export

---

## 🚀 Download & Build

### 📥 Prebuilt Releases (Recommended)
Download ready-to-run builds for **Windows** (`mischiefpingu-windows-x64.zip`) and **Linux** (`AppImage` / `zip`) from [**Releases**](https://github.com/pedrammo1/mischiefpingu/releases).

### 🛠️ Build from Source

**Linux prerequisites:**
```bash
sudo apt install libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev
```

**Build commands:**
```bash
flutter pub get
flutter build windows --release --no-tree-shake-icons   # Windows
flutter build linux --release --no-tree-shake-icons     # Linux (or ./tool/build-linux.sh)
```

---

## 🙏 Acknowledgments

* [**Upstream MischiefPingu**](https://github.com/FossilizedProgrammer/mischiefpingu) by [**FossilizedProgrammer**](https://github.com/FossilizedProgrammer)
* [**Aether**](https://github.com/CluvexStudio/Aether) · [**SunAndLion Psiphon**](https://github.com/shirokhorshid/psiphon-tunnel-core) · [**Official Psiphon**](https://github.com/Psiphon-Labs/psiphon-tunnel-core-binaries) · [**Tor Project**](https://www.torproject.org/) · [**wireproxy**](https://github.com/nwtgck/wireproxy) · [**AmneziaWG**](https://github.com/amnezia-vpn/amneziawg-go) · [**sstp-proxy**](https://github.com/FossilizedProgrammer/sstp-proxy) · [**firefox-vpn-go**](https://github.com/FossilizedProgrammer/firefox-vpn-go) · [**Lantern**](https://github.com/getlantern/lantern) · [**Geph**](https://github.com/geph-official/geph5) · [**npv-go**](https://github.com/FossilizedProgrammer/npv-go) · [**Flutter**](https://flutter.dev/)

---

## 📄 License

This project is released under the **GNU General Public License v3.0**. See [`LICENSE`](LICENSE) for details.
