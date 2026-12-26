<div align="center">

# 🚀 POCOCNLauncher — Official HyperOS CN Launcher for POCO

**Replace the stripped-down Global POCO Launcher with the smooth, feature-rich Chinese HyperOS System Launcher (`com.miui.home`) on HyperOS 3 & HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#-multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](DONATE.md)

🌐 **Read in your language (20 Languages):**
**English** · [Русский](docs/README.ru.md) · [简体中文](docs/README.zh-CN.md) · [繁體中文](docs/README.zh-TW.md) · [Español](docs/README.es.md) · [Português](docs/README.pt-BR.md) · [Bahasa Indonesia](docs/README.id.md) · [Türkçe](docs/README.tr.md) · [हिन्दी](docs/README.hi.md) · [العربية](docs/README.ar.md) · [Tiếng Việt](docs/README.vi.md) · [ไทย](docs/README.th.md) · [Deutsch](docs/README.de.md) · [Français](docs/README.fr.md) · [Italiano](docs/README.it.md) · [Polski](docs/README.pl.md) · [Українська](docs/README.uk.md) · [日本語](docs/README.ja.md) · [한국어](docs/README.ko.md) · [فارسی](docs/README.fa.md)

<br/>

<img src="assets/poster.png" alt="POCOCNLauncher — Xiaomi CN Launcher on Global HyperOS" width="640" />

</div>

---

## ✨ Why Do You Need POCOCNLauncher?

If you use a **POCO** smartphone (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, M8-series, etc.) on Global, EEA, or RU HyperOS ROMs, you know that **POCO Launcher** (`com.mi.android.globallauncher`) is heavily limited compared to Xiaomi's flagship **HyperOS System Launcher** (`com.miui.home`):

* 🐌 **Missing flagship animations** — no smooth app open/close physics, no blur/glass transitions, and fewer customization options.
* 📁 **Limited folders & layout** — no enlarged XXL folders, no advanced icon sizing, and no stacked/iOS-style Recents.
* 🎨 **Global icon borders** — ugly white/colored frames around third-party icons instead of clean Chinese HyperOS icons.
* ⚠️ **Manual APK installs fail** — installing `MiuiHome.apk` manually crashes with `INSTALL_FAILED_CONFLICTING_PROVIDER`, missing `priv-app` permissions, or broken gesture navigation (Recents).

**POCOCNLauncher** solves all of this in **one click** as a clean, systemless root module — **no ROM flashing required, and 100% reversible!**

---

## 🔥 Key Features

| Feature | Stock POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **App Opening & Closing Physics** | Basic | ✨ **Flagship HyperOS Smooth Animations** |
| **Recents / Task Manager** | Vertical / Basic | 📱 **Stacked (iOS-style), Horizontal & Grid** |
| **Super Folders (XXL / 2x2 / 3x3)** | ❌ Limited | ✅ **Full Support** |
| **CN Icons & Default Theme** | White borders | 🎨 **Clean Official CN Icons (No Borders)** |
| **Gesture Navigation & Recents Overlay** | Stock | ✅ **Auto-configured (`ro.miui.product.home`)** |
| **Root Manager Support** | — | 🛡️ **Magisk, KernelSU, KSU-Next & APatch** |
| **One-Tap Module Updates** | — | 🔄 **Built-in `updateJson` Auto-Update** |
| **Installer Language** | — | 🌍 **Auto-detects System Language (20 Languages)** |

---

## 📦 Versioning: HyperOS 3 vs HyperOS 4

HyperOS 3 and HyperOS 4 use completely different launcher architectures, so **POCOCNLauncher** maintains two dedicated release branches using the exact version from the official launcher APK:

| Branch | Version Format | Current Release | Architecture | Target System |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (uses system runtime) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Final stable HOS3 build) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Smart Branch Auto-Updates:**
> * Installing **`HOS4_*`** configures `update.json` — pressing **Update** in KernelSU / Magisk / APatch will only fetch newer **HyperOS 4** releases.
> * Installing **`HOS3_*`** configures `update-hos3.json` — pressing **Update** keeps you safely on the **HyperOS 3** branch!

---

## 📥 Download & Installation

### 1. Download the right ZIP for your ROM
👉 Go to [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) and download:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — for **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — for **HyperOS 3**

### 2. Flash in your Root Manager
* **Magisk / APatch:** Open Manager → **Modules** → **Install from storage** → select the ZIP → **Reboot**.
* **KernelSU / KernelSU-Next:**
  1. **Requires persistent root** (temp root like GhostLock activates after `PackageManagerService` scans `/product/priv-app`, so stock POCO Launcher cannot be hidden reliably).
  2. Install a metamodule with **OverlayFS / whiteout (`mknod c 0 0`) support** — such as **Hybrid-Mount** or **meta-overlayfs** — so `/product/priv-app` mounts and hides `MiLauncherGlobal` properly. *(Note: `NoMount` does not support `c 0 0` directory whiteouts.)*
  3. Open KernelSU → **Modules** → **Install** → select the ZIP → **Reboot**.
  4. On first boot, the module automatically sets `com.miui.home` as your default `HOME` role and configures `umount_modules=false` for `com.miui.home` in KSU!

> ⚠️ **Note for Hybrid-Mount users when updating:** After updating the module, run `sync; sync` before rebooting (or reboot twice) to ensure F2FS flushes all mounted APK files cleanly.

### 3. How to Uninstall / Restore POCO Launcher
Want to go back? Simply **disable or remove** `POCO CN Launcher` in Magisk / KernelSU / APatch and **reboot**. Your original POCO Launcher will be restored immediately with zero leftover changes.

---

## 🌍 Multilingual Installer

During installation, `customize.sh` automatically detects your phone's system locale (`persist.sys.locale` / `ro.product.locale`) and prints all status messages, warnings, and instructions in your native language (**20 languages**, with English fallback):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Support the Project

Behind every release are dozens of hours of work: extracting official CN HyperOS 4/3 firmware, adapting the Rust/Flutter runtime, testing Magisk/KernelSU/APatch compatibility, and maintaining 20 languages — **100% free and with zero ads**.

> 💭 *Even a small contribution isn't just a transfer — it's a signal that smooth flagship animations bring joy to your screen every day, and the best motivation to ship new HyperOS updates faster.*

* 💳 **International Card (Mastercard):** `5324 1030 0026 8490` *(outside Russia)*
* 💳 **Russian Card (МИР):** `2204 3206 8152 8073` *(Russia)*
* 📱 **Inside the Module:** Tap the **WebUI** button on the module card (right before the Update button) to open the **light-theme diagnostics window** (checks Hybrid-Mount, `com.miui.home`, HOME role, `umount_modules`, Rust runtime, and Theme DRM guard), and tap the **`$`** button on the module card (or `DONATE.md` inside WebUI) for the standalone support page!
* 📄 **Full Details:** [DONATE.md](DONATE.md) (payment methods are synced via [`donate.json`](donate.json)).

---

## ❓ FAQ

<details>
<summary><b>Will this work on POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Yes! It is designed for POCO devices running Global, EEA, RU, ID, TR, or TW HyperOS 3 / HyperOS 4 ROMs. It hides `MiLauncherGlobal` systemlessly and injects `HyperOSLauncher` (`com.miui.home`) with proper `privapp-permissions` and Recents overlay.
</details>

<details>
<summary><b>Why is HyperOS 4 larger (~157 MB) than HyperOS 3 (~97 MB)?</b></summary>

Starting with HyperOS 4, Xiaomi migrated parts of the System Launcher to a **Rust/Flutter** engine. `HyperOSLauncher.apk` includes AOT-compiled native binaries (`libapp.so` + `libapp_launcher.so`, ~61 MB) alongside HyperOS 4 CN theme/icon assets, while using the ROM's built-in `hyperos.rustruntime.v5`.
</details>

<details>
<summary><b>Does the "Update" button in KernelSU / Magisk work?</b></summary>

Yes! Every release includes `updateJson` pointing directly to `update.json` (HOS4) or `update-hos3.json` (HOS3). Just tap **Update** inside your root manager whenever a new launcher version is released.
</details>

<details>
<summary><b>Why did a loading spinner appear on the desktop when unlocking after several hours of idle?</b></summary>

That spinner is **not** normal HyperOS behavior. On HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), stale unsigned files in `/data/system/theme/miui_mod_icons` (left behind by older manual CN-icon scripts) trigger Xiaomi's 8-hour `ThemeReceiver-drm` check (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), forcing the Flutter engine to detach and reload on the next unlock. **POCOCNLauncher** now automatically cleans and guards against this during installation, on every boot, and via **Action** / **WebUI** — while keeping official CN icons cleanly mounted at `/product/media/theme/miui_mod_icons/`.
</details>

---

<details>
<summary>🔍 <b>Keywords & Tags (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
