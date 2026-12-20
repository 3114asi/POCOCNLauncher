# Changelog

## 2026-12-21 — Native Module Card Donate, WebUI Diagnostics Fix & Header Cleanup
* **Module Card Donate (`module.prop`):**
  * Added `donate=https://github.com/3114asi/POCOCNLauncher/blob/main/DONATE.md` to `module.prop.in` (and `tools/repack_release.py`), enabling the native Donate button directly on the module card in supported root managers (such as KernelSU-Next) alongside Action/WebUI/Update.
* **WebUI Diagnostics Fix (`webroot/index.html`):**
  * Fixed the `ksu.exec()` shell command builder from `.join("; ")` to `.join("\n")`, eliminating the POSIX `sh` syntax error (`then;` / `else;`) that caused false missing-component errors for `Hybrid-Mount` and `com.miui.home`.
  * Removed the redundant `$` button and donate modal from the WebUI diagnostics header (keeping the `💖 DONATE.md` link in the bottom card) and fixed title/subtitle flex truncation so it no longer overlaps the language selector.

## 2026-12-21 — Diagnostics WebUI, Hybrid-Mount Check & Dual Donate
* **Installer (`customize.sh`) & Boot Service (`service.sh`):**
  * Added an immediate localized `"Installing POCOCNLauncher... Please wait."` banner at the start of `customize.sh` so installation never looks frozen.
  * Added explicit **Hybrid-Mount** (`hybrid_mount`) checks during installation, at every boot in `service.sh` (dynamically prepends a `⚠️` warning to `module.prop` description and logs to `logcat` if missing/disabled), and in `action.sh` — **automatically skipped on Magisk**, which uses its built-in Magic Mount.
* **Light-Theme WebUI (`webroot/index.html`):**
  * Redesigned the main WebUI window in a clean **light theme** with live device diagnostics (Hybrid-Mount, `com.miui.home` & HOME role, hidden `MiLauncherGlobal`, KernelSU `umount_modules=false`, and Rust/Flutter runtime).
  * Added a **`$`** button in the header opening a **light-theme Donate modal** live-synced with `donate.json`.
* **Payment Methods (`donate.json` & `DONATE.md`):**
  * Separated **International Card (Mastercard)** (`5324 1030 0026 8490`) and **Russian Card (МИР)** (`2204 3206 8152 8073`).

## HOS4_8.01.03.1029 (2026-12-21)
* **HyperOS 4 Branch (`update.json`):**
  * Official CN HyperOS Launcher `8.01.03.1029` (`RELEASE-8.01.03.1029-261123-12081903-R`, `versionCode: 801031029`).
  * Bundled official Rust/Flutter runtime (`libhyper_os_flutter.so` + `hyperos.rustruntime.jar`) with `rust.runtime_active=1`.
  * Universal installer (`Magisk`, `KernelSU`, `KernelSU-Next`, `APatch`) expanded to **20 languages** (`en`, `ru`, `zh-CN`, `zh-TW`, `es`, `pt`, `id`, `tr`, `hi`, `ar`, `vi`, `th`, `de`, `fr`, `it`, `pl`, `uk`, `ja`, `ko`, `fa`).
  * Added **WebUI (`webroot/index.html`)** and **`action.sh`** support button on the module card (live-synced with `donate.json`).
  * Enabled `updateJson` for one-tap updates inside root managers.

## HOS3_7.50.06.2593 (2026-12-21)
* **HyperOS 3 Branch (`update-hos3.json`):**
  * Final stable Java/DEX CN HyperOS Launcher for HyperOS 3: `7.50.06.2593` (`RELEASE-7.50.06.2593-09011655`, `versionCode: 750062593`).
  * Includes CN default theme & icons without white borders, `privapp-permissions`, and Recents fallback overlay.
  * Universal installer (`Magisk`, `KernelSU`, `KernelSU-Next`, `APatch`) with **20-language** detection, WebUI/Action support page, and dedicated `update-hos3.json` OTA channel.
