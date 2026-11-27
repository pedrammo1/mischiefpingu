# 🐧 MischiefPingu — форк с автоматическим системным прокси

<div align="center">

**Мультиядерный клиент — Psiphon • Aether • Tor • SSTP • WireGuard • Firefox VPN • Lantern • Geph • NPV Tunnel • Fluxcore**

Графический интерфейс на Flutter для настольных ОС (Windows и Linux), объединяющий 10 ядер обхода цензуры — **со встроенным автоматическим системным прокси (Auto System Proxy), включённым по умолчанию**.

[![GitHub Fork](https://img.shields.io/badge/GitHub-pedrammo1/mischiefpingu-blue?logo=github)](https://github.com/pedrammo1/mischiefpingu)
[![Upstream](https://img.shields.io/badge/Upstream-FossilizedProgrammer/mischiefpingu-6e7681?logo=github)](https://github.com/FossilizedProgrammer/mischiefpingu)
[![License](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)

[فارسی](README.md) | [English](README.en.md) | [中文](README.zh.md) | **Русский**

</div>

---

## 🚀 Чем этот форк отличается от оригинала

Оригинальный MischiefPingu после подключения любого ядра поднимает только локальный прокси на `127.0.0.1` и не настраивает системный прокси ОС. В этом форке ([`pedrammo1/mischiefpingu`](https://github.com/pedrammo1/mischiefpingu)) функция **Auto System Proxy** встроена непосредственно в приложение:

| Возможность | Оригинал | Этот форк (`pedrammo1`) |
|-------------|----------|-------------------------|
| **Автоматический системный прокси** | ❌ Нет (нужна ручная настройка или расширение браузера) | ✅ **Встроен и включён по умолчанию** при подключении любого ядра |
| **Интеграция с Windows** | ❌ Вручную | ✅ Настройка реестра `HKCU\...\Internet Settings` + мгновенное обновление `WinINet` через `dart:ffi` (без перезапуска браузера) |
| **Интеграция с Linux (GNOME)** | ❌ Вручную | ✅ Автоматическая настройка `gsettings` (`org.gnome.system.proxy`) |
| **Поддержка всех 10 ядер** | Только локальные порты | ✅ Предпочитает **HTTP**-прокси; автоматически использует **SOCKS5** для ядер без HTTP (**Aether**, **WireGuard**) |
| **Приоритет цепочек туннелей** | — | ✅ Отслеживает порядок подключения, направляя системный прокси на верхний туннель в цепочке |
| **Безопасная очистка при отключении / выходе** | — | ✅ Автоматически отключает системный прокси при разрыве связи или закрытии приложения |
| **Переключатель и статус в настройках** | — | ✅ Переключатель и индикатор активного прокси в **Общие настройки → Системный прокси** |
| **Обновление приложения** | Оригинальный репозиторий | ✅ Проверка и загрузка релизов из этого форка (`pedrammo1/mischiefpingu`) |
| **Документация** | EN / FA / RU / ES | ✅ Обновлена на 4 языках (**персидский [по умолчанию]**, английский, китайский, русский) |

> **Благодарность:** Вся основная архитектура и интеграции ядер принадлежат [`FossilizedProgrammer/mischiefpingu`](https://github.com/FossilizedProgrammer/mischiefpingu) (лицензия **GPL-3.0**).

---

## ⚠️ Правовые уведомления

> * Это **неофициальный** клиент Psiphon, не связанный с компанией Psiphon Inc. и не одобренный ею.  
> * Это **неофициальный** клиент Firefox VPN, не связанный с Mozilla Foundation и не поддерживаемый ею.

---

## ✨ Возможности

### 🔌 10 подключаемых ядер

| Ядро | Описание |
|------|----------|
| **Psiphon** | Официальный `psiphon-tunnel-core` вместе с форком SunAndLion для CDN-фронтинга |
| **Aether** | Протоколы MASQUE / MIM / WireGuard / Gool с автоматическим сканированием endpoint |
| **Tor** | Интеграция expert-bundle — obfs4, meek, webtunnel, scramblesuit, snowflake через `lyrebird` + conjure |
| **SSTP** | SSTP-прокси клиент от автора оригинального проекта |
| **WireGuard** | Пользовательский клиент wireproxy с ядрами **Standard** и **AmneziaWG** |
| **Firefox VPN** | Встроенный клиент **IP Protection** (`ffvpn` на базе Mozilla VPN) |
| **Lantern** | Движки **Radiance** (по умолчанию, Lantern v10) и **Classic** с локальным SOCKS5/HTTP |
| **Geph** | Неофициальный клиент **Geph 5** (`geph5-proxy`) с выбором страны выхода |
| **NPV Tunnel** | Клиент `npv-go` для `.npvs`-конфигов из Android-приложения **NPV Tunnel V2raySSH** |
| **Fluxcore** | Официальный клиент флота Fluxcore (`fluxcore`) с поддержкой WireGuard, AmneziaWG, WireGuard-over-TLS и multi-hop |

### 🔗 Цепочки туннелей и инструменты

- **Цепочки туннелей:** любое ядро может работать поверх другого как upstream-переход; системный прокси автоматически переключается на конечный туннель.
- **Сканер IP CDN и разведка SNI:** пресеты Cloudflare, Akamai, Fastly, Google CDN, CloudFront, Azure.
- **VPN Gate и сканер мостов Tor:** параллельная проверка задержки и доступности.
- **Обновление ядер и диагностика:** встроенный обновлятор бинарников, мониторинг состояния туннелей и качества сети.

---

## 🚀 Скачивание и сборка

### 📥 Готовые сборки (рекомендуется)
Скачайте готовые архивы для **Windows** (`mischiefpingu-windows-x64.zip`) и **Linux** (`AppImage` / `zip`) со страницы [**Releases**](https://github.com/pedrammo1/mischiefpingu/releases).

### 🛠️ Сборка из исходного кода

**Зависимости для Linux:**
```bash
sudo apt install libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev
```

**Команды сборки:**
```bash
flutter pub get
flutter build windows --release --no-tree-shake-icons   # Windows
flutter build linux --release --no-tree-shake-icons     # Linux (или ./tool/build-linux.sh)
```

---

## 🙏 Благодарности

* [**Оригинальный MischiefPingu**](https://github.com/FossilizedProgrammer/mischiefpingu) — автор [**FossilizedProgrammer**](https://github.com/FossilizedProgrammer)
* [**Aether**](https://github.com/CluvexStudio/Aether) · [**SunAndLion Psiphon**](https://github.com/shirokhorshid/psiphon-tunnel-core) · [**Официальный Psiphon**](https://github.com/Psiphon-Labs/psiphon-tunnel-core-binaries) · [**Tor Project**](https://www.torproject.org/) · [**wireproxy**](https://github.com/nwtgck/wireproxy) · [**AmneziaWG**](https://github.com/amnezia-vpn/amneziawg-go) · [**sstp-proxy**](https://github.com/FossilizedProgrammer/sstp-proxy) · [**firefox-vpn-go**](https://github.com/FossilizedProgrammer/firefox-vpn-go) · [**Lantern**](https://github.com/getlantern/lantern) · [**Geph**](https://github.com/geph-official/geph5) · [**npv-go**](https://github.com/FossilizedProgrammer/npv-go) · [**Flutter**](https://flutter.dev/)

---

## 📄 Лицензия

Проект распространяется под лицензией **GNU General Public License v3.0**. Подробности в файле [`LICENSE`](LICENSE).
