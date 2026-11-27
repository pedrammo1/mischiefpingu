<div dir="rtl">

# 🐧 پینگوی شیطون — نسخهٔ فورک با پروکسی سیستم خودکار (MischiefPingu)

<div align="center">

**کلاینت چند-هسته‌ای — سایفون • اتر • تور • اس‌اس‌تی‌پی • وایرگارد • وی‌پی‌ان فایرفاکس • لنترن • گِف • ان‌پی‌وی تانل • Fluxcore**

یک رابط گرافیکی Flutter برای دسکتاپ (ویندوز و لینوکس) که ۱۰ هستهٔ عبور از سانسور را در یک محیط یکپارچه جمع می‌کند — **به‌همراه تنظیم خودکار و بومیِ System Proxy سیستم‌عامل به‌صورت پیش‌فرض**.

[![GitHub Fork](https://img.shields.io/badge/GitHub-pedrammo1/mischiefpingu-blue?logo=github)](https://github.com/pedrammo1/mischiefpingu)
[![Upstream](https://img.shields.io/badge/Upstream-FossilizedProgrammer/mischiefpingu-6e7681?logo=github)](https://github.com/FossilizedProgrammer/mischiefpingu)
[![License](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)

**فارسی** | [English](README.en.md) | [中文](README.zh.md) | [Русский](README.ru.md)

</div>

---

## 🚀 تفاوت‌های این فورک با نسخهٔ اصلی

نسخهٔ اصلی MischiefPingu پس از اتصال هر موتور، فقط یک پروکسی محلی روی `127.0.0.1` باز می‌کند و تنظیمات پروکسی سیستم‌عامل را تغییر نمی‌دهد. این فورک ([`pedrammo1/mischiefpingu`](https://github.com/pedrammo1/mischiefpingu)) قابلیت **Auto System Proxy** را به‌صورت بومی و یکپارچه داخل خود برنامه اضافه کرده است:

| ویژگی | نسخهٔ اصلی | این فورک (`pedrammo1`) |
|------|-------------|------------------------|
| **تنظیم خودکار System Proxy** | ❌ ندارد (نیاز به تنظیم دستی یا افزونه مرورگر) | ✅ **بومی و به‌صورت پیش‌فرض فعال** بلافاصله پس از اتصال هر موتور |
| **پشتیبانی ویندوز** | ❌ دستی | ✅ ثبت در رجیستری ویندوز + رفرش فوری `WinINet` از طریق `dart:ffi` (بدون نیاز به ری‌استارت مرورگر) |
| **پشتیبانی لینوکس (GNOME)** | ❌ دستی | ✅ پیکربندی خودکار `gsettings` (`org.gnome.system.proxy`) |
| **پشتیبانی از همهٔ ۱۰ موتور** | پروکسی محلی | ✅ اولویت با پورت **HTTP** و در هسته‌های فقط-SOCKS (مثل **Aether** و **WireGuard**) استفادهٔ خودکار از **SOCKS5** |
| **تونل‌های زنجیره‌ای (Chained Tunnels)** | — | ✅ تشخیص هوشمند پشتهٔ اتصال؛ پروکسی سیستم خودکار روی بالاترین تونل زنجیره‌ای تنظیم می‌شود |
| **پاک‌سازی ایمن هنگام قطع / خروج** | — | ✅ خاموش‌شدن خودکار System Proxy به محض قطع اتصال یا بستن برنامه تا اینترنت سیستم قطع نماند |
| **تنظیمات و نمایش وضعیت زنده** | — | ✅ کلید فعال/غیرفعال و نمایشگر وضعیت زنده (نام موتور و پورت فعال) در بخش **تنظیمات عمومی → System Proxy** |
| **آپدیت خودکار برنامه** | مخزن اصلی | ✅ بررسی و دانلود نسخه‌های جدید از همین فورک (`pedrammo1/mischiefpingu`) |
| **مستندات** | EN / FA / RU / ES | ✅ مستندات بازنویسی‌شده به ۴ زبان (**فارسی [پیش‌فرض]**، انگلیسی، چینی، روسی) |

> **نکته:** این فورک صرفاً قابلیت‌های بالا را اضافه کرده و اعتبار اصلی طراحی، معماری و توسعهٔ برنامه متعلق به [`FossilizedProgrammer/mischiefpingu`](https://github.com/FossilizedProgrammer/mischiefpingu) تحت مجوز **GPL-3.0** است.

---

## ⚠️ اطلاعیهٔ حقوقی دربارهٔ سایفون

> این یک کلاینت **غیررسمی** سایفون است و هیچ‌گونه وابستگی یا تأییدی از سوی شرکت Psiphon Inc. ندارد.  
> نام «سایفون / Psiphon» و هستهٔ رسمی سایفون، متعلق به شرکت Psiphon Inc. است.

---

## ⚠️ اطلاعیهٔ حقوقی دربارهٔ وی‌پی‌ان فایرفاکس

> این یک کلاینت **غیررسمی** وی‌پی‌ان فایرفاکس است و هیچ‌گونه وابستگی یا تأییدی از سوی فایرفاکس (موزیلا) ندارد.  
> نام‌های «Firefox» و «Mozilla» متعلق به بنیاد Mozilla هستند. این پروژه توسط موزیلا حمایت، پشتیبانی یا تأیید نمی‌شود و یک محصول رسمی موزیلا نیست.

---

## ✨ امکانات

### 🔌 ۱۰ هستهٔ قابل اتصال

| هسته | توضیحات |
|------|---------|
| **سایفون (Psiphon)** | باینری رسمی `psiphon-tunnel-core` به‌همراه فورک شیر و خورشید (SunAndLion) برای فرانتینگ CDN |
| **اتر (Aether)** | پروتکل‌های MASQUE / MIM / WireGuard / Gool با اسکن خودکار اندپوینت |
| **تور (Tor)** | یکپارچه‌سازی expert-bundle — ترنسپورت‌های obfs4، meek، webtunnel، scramblesuit و snowflake از طریق باینری `lyrebird` و همچنین conjure (`conjure-client`) |
| **اس‌اس‌تی‌پی (SSTP)** | کلاینت پروکسی SSTP، توسعه‌داده‌شده توسط سازندهٔ برنامه اصلی |
| **وایرگارد (WireGuard)** | کلاینت userspace مبتنی بر wireproxy با دو هسته: **Standard** (wireguard-go) و **AmneziaWG** (نسخهٔ مبهم‌سازی‌شده برای سانسور سنگین) |
| **وی‌پی‌ان فایرفاکس (Firefox VPN)** | کلاینت داخلی **IP Protection** فایرفاکس (`ffvpn`، مبتنی بر Mozilla VPN) — ورود با حساب Firefox Account و ارائهٔ پروکسی محلی SOCKS5/HTTP |
| **لنترن (Lantern)** | دو موتور: **Radiance** (`lantern-radiance`، موتور کلاینت رسمی لنترن ۱۰ — پیش‌فرض) و **Classic** (باینری headless `lantern`) با پروکسی محلی SOCKS5/HTTP و آپدیت‌کنندهٔ داخلی |
| **گِف (Geph)** | کلاینت غیررسمی **Geph 5** (`geph5-proxy`) — ساخت/ورود حساب، انتخاب کشور خروجی رایگان/پرمیوم، پروکسی محلی SOCKS5/HTTP |
| **ان‌پی‌وی تانل (NPV Tunnel)** | کلاینت `npv-go` — رمزگشایی کانفیگ‌های `.npvs` خروجی اپ اندرویدی **NPV Tunnel V2raySSH**، سنجش تأخیر همهٔ سرورها و اتصال به سریع‌ترین گزینهٔ سالم |
| **Fluxcore** | کلاینت رسمی فلیت Fluxcore (`fluxcore`) — کشف گیت‌وی‌های امضاشده، پشتیبانی از WireGuard، AmneziaWG و WireGuard-over-TLS، مسیر چندهاپ اختیاری و پورت‌های محلی مجزای SOCKS5 و HTTP |

**ویژگی‌های عمومی:**  
**تنظیم خودکار System Proxy (ویژهٔ این فورک)**؛ پورت SOCKS/HTTP محلی در همهٔ هسته‌ها؛ Share-on-LAN در همهٔ هسته‌ها به‌جز وی‌پی‌ان فایرفاکس و لنترن؛ اتصال مجدد خودکار در سایفون، تور، اس‌اس‌تی‌پی، اتر، وایرگارد، ان‌پی‌وی و Fluxcore؛ و پیست مستقیم کانفیگ، URI یا لیست بریج.

---

### 🧠 حالت‌های هوشمند اتصال (سایفون)

| حالت | توضیحات |
|------|---------|
| **فرانتینگ (CDN)** | فورک شیر و خورشید با تنظیم `FRONTED-MEEK-CDN-OSSH`. بهترین گزینه برای سانسور سنگین |
| **Conduit (WebRTC Inproxy)** | رله‌های غیرمتمرکز همتا |
| **مستقیم** | هستهٔ رسمی سایفون بدون فرانتینگ |

---

### 🔗 تونل‌های زنجیره‌ای (Chained Tunnels)

هر هستهٔ درحال‌اجرا می‌تواند به‌عنوان پرش آپ‌استریم برای تونلی استفاده شود که روی آن سوار می‌شود (و در این فورک، پروکسی سیستم به‌صورت خودکار روی تونل نهایی قرار می‌گیرد):

| تونل | می‌تواند از این‌ها عبور کند |
|------|------------------------------|
| **تور** | اتر · سایفون · اس‌اس‌تی‌پی · وایرگارد · وی‌پی‌ان فایرفاکس · لنترن · گِف · ان‌پی‌وی · پروکسی دستی |
| **سایفون** | تور · اس‌اس‌تی‌پی · وایرگارد · وی‌پی‌ان فایرفاکس · لنترن · گِف · ان‌پی‌وی · پروکسی دستی |
| **اس‌اس‌تی‌پی** | اتر · سایفون · تور · وایرگارد · وی‌پی‌ان فایرفاکس · لنترن · گِف · ان‌پی‌وی · پروکسی دستی |
| **وی‌پی‌ان فایرفاکس** | اتر · سایفون · تور · اس‌اس‌تی‌پی · وایرگارد · لنترن · گِف · ان‌پی‌وی · پروکسی دستی |
| **لنترن** | اتر · سایفون · تور · اس‌اس‌تی‌پی · وایرگارد · وی‌پی‌ان فایرفاکس · گِف · ان‌پی‌وی · پروکسی دستی |
| **گِف** | اتر · سایفون · تور · اس‌اس‌تی‌پی · وایرگارد · وی‌پی‌ان فایرفاکس · لنترن · ان‌پی‌وی · پروکسی دستی |

---

### 🎛️ پروفایل‌های اتر، اسکنر CDN و ابزارهای دیگر

- **پروفایل‌های اتر:** تطبیقی (Adaptive)، سیگنال ناپایدار (Patchy)، شبکه محدود (Strict) و دستی (Manual) با به خاطر سپردن آخرین اندپوینت موفق
- **اسکنر آی‌پی CDN:** پیش‌تنظیم‌های Cloudflare، Akamai، Fastly، Google CDN، CloudFront، Azure به‌همراه اسناوت SNI و اعمال Top 5 / Top 20
- **دریافت‌کنندهٔ VPN Gate:** استخراج سرورها از `vpngate.net` و بررسی سلامت موازی با TCP + TLS ClientHello
- **آپدیت داخلی هسته‌ها:** بروزرسانی باینری‌های اتر، تور، سایفون، شیر و خورشید، SSTP، wireproxy/AmneziaWG، وی‌پی‌ان فایرفاکس، لنترن و ان‌پی‌وی
- **مانیتورینگ کامل:** سلامت تونل (تأخیر، پکت‌لاس، جیتر)، کیفیت اینترنت، اسکنر بریج و گزارش عیب‌یابی امن
- **پنگوئنی که به رویدادهای اتصال واکنش نشان می‌دهد!** 🐧

---

## 🚀 دانلود، نصب و بیلد

### 📥 دانلود نسخهٔ آماده (پیشنهادی)
آخرین نسخهٔ کامپایل‌شده برای **ویندوز** (`mischiefpingu-windows-x64.zip`) و **لینوکس** (`AppImage` و `zip`) را از صفحهٔ [**Releases**](https://github.com/pedrammo1/mischiefpingu/releases) دانلود و اجرا کنید.

### 🛠️ بیلد از سورس

**پیش‌نیاز لینوکس:**
```bash
sudo apt install libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev
```

**دریافت وابستگی‌ها و بیلد:**
```bash
flutter pub get
flutter build windows --release --no-tree-shake-icons   # ویندوز
flutter build linux --release --no-tree-shake-icons     # لینوکس (یا اجرای ./tool/build-linux.sh)
```

---

## 🙏 قدردانی و اعتبارها

* [**MischiefPingu (نسخهٔ اصلی)**](https://github.com/FossilizedProgrammer/mischiefpingu) ساختهٔ [**FossilizedProgrammer**](https://github.com/FossilizedProgrammer)
* [**Aether**](https://github.com/CluvexStudio/Aether) · [**SunAndLion Psiphon**](https://github.com/shirokhorshid/psiphon-tunnel-core) · [**Official Psiphon**](https://github.com/Psiphon-Labs/psiphon-tunnel-core-binaries) · [**Tor Project**](https://www.torproject.org/) · [**wireproxy**](https://github.com/nwtgck/wireproxy) · [**AmneziaWG**](https://github.com/amnezia-vpn/amneziawg-go) · [**sstp-proxy**](https://github.com/FossilizedProgrammer/sstp-proxy) · [**firefox-vpn-go**](https://github.com/FossilizedProgrammer/firefox-vpn-go) · [**Lantern**](https://github.com/getlantern/lantern) · [**Geph**](https://github.com/geph-official/geph5) · [**npv-go**](https://github.com/FossilizedProgrammer/npv-go) · [**Flutter**](https://flutter.dev/)

---

## 📄 مجوز

این پروژه تحت مجوز **GNU General Public License v3.0** منتشر شده است.  
برای جزئیات بیشتر، فایل [`LICENSE`](LICENSE) را مطالعه کنید.

</div>
