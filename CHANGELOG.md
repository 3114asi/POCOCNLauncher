# Changelog

## HOS4_8.01.03.1675 (2026-12-31)
* **HyperOS 4 Branch (`update.json`):**
  * Updated CN HyperOS Launcher to `8.01.03.1675` (`RELEASE-8.01.03.1675-261221-12281611-R`, `versionCode: 801031675`).

## HOS4_8.01.03.1383-r2 & HOS3_7.50.06.2593-r2 (2026-12-27)
* **Module Maintenance Release (`versionCode`: HOS4 `801031384`, HOS3 `750062594`):**
  * Triggers OTA updates in KernelSU / KernelSU-Next / Magisk / APatch for all existing users while keeping the proven CN Launcher APKs (`8.01.03.1383` for HyperOS 4, `7.50.06.2593` for HyperOS 3).
  * Ships the **8-hour `ThemeReceiver-drm` unlock reload spinner fix** (`cleanup_theme_drm_trap` in `customize.sh`, `service.sh`, and `action.sh`).
  * Ships **20-language WebUI diagnostics**, including the **Theme DRM Guard** check and the native system Rust/Flutter runtime check on HyperOS 4.
  * Ships **universal metamodule detection** (`metamodule=1`, `meta-overlayfs`, `magic_mount_rs`, `mountify`, `NoMount` warning) and **4-state `umount_modules` check** (Issue #1).
  * Keeps `versionCode` only `+1` above the launcher APK code so future `mobileosupdates.com` auto-updates continue seamlessly.

## 2026-12-26 — Universal Metamodule Detection & Refined `umount_modules` Diagnostics (Issue #1)
* **Universal Metamodule Detection (`module/service.sh`, `module/action.sh`, `module/customize.sh`, `module/webroot/index.html`):**
  * Replaced the hardcoded `/data/adb/modules/hybrid_mount` check with detection of any active metamodule (`metamodule=1` in `module.prop`, plus known IDs such as `hybrid_mount`, `meta-overlayfs`, `meta_overlayfs`, `magic_mount_rs`, `mountify`, `nomount`, `NoMount`).
  * `customize.sh` now checks both `/data/adb/modules_update/*` and `/data/adb/modules/*`, keeping the `sync; sync` reboot notice strictly for `hybrid_mount`.
  * Added an explicit warning when **NoMount** is detected, explaining that it may not process `mknod c 0 0` whiteouts to hide stock `MiLauncherGlobal`.
* **Refined `umount_modules` Check (`module/webroot/index.html`):**
  * Expanded the check from a binary `"umount_modules": false` grep to 4 explicit states (`off` / `on` / `default` / `unknown`) so BakaSU/KernelSU setups using `"use_default": true` (global setting) or returning empty/non-standard `ksud` output no longer trigger false-positive warnings.
* **Requirements Clarified (`README.md`):**
  * Noted that KernelSU-based setups require **persistent root** (temp root like GhostLock runs after `PackageManagerService` scans `/product/priv-app`) and a metamodule with **OverlayFS / whiteout support**.
* **Verification:**
  * Verified all shell (`sh -n`), WebUI JS (`node --check`), and 30 unit tests covering `service.sh`, `action.sh`, `customize.sh`, and `renderDiagnostics()` scenarios (30/30 passed).

## 2026-12-26 — Fix 8-Hour Unlock Desktop Reload Spinner (`ThemeReceiver-drm`), 20-Language WebUI & Docs Sync
* **Root-Cause Fix for Intermittent Desktop Loading Spinner on Unlock:**
  * On HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), stale unsigned files in `/data/system/theme/miui_mod_icons` (left over by legacy CN-icon scripts) triggered Xiaomi's ~8-hour `ThemeReceiver-drm` check (`DRM_ERROR_ASSET_NOT_MATCH`). Because `/data/system/theme/miui_mod_icons` is owned by `system_theme:system_theme` (`0755`), `system_server` (`uid=1000`) could not delete it, yet still emitted `CONFIG_THEME_CHANGED` (`0x00400000`). Since HyperOS 4 disables `relaunch_keep_engine`, the launcher detached and cold-restarted its Flutter/Dart engine on the next unlock — showing a desktop loading/refresh spinner.
  * Added automatic cleanup (`cleanup_theme_drm_trap`) in `module/service.sh` (every boot), `module/customize.sh` (on install/update, localized across all 20 languages), and `module/action.sh` (on tap) to remove stale `/data/system/theme/miui_mod_icons` and `/data/system/theme/default`, clear `/data/system/theme_magic/customized_icons/*`, and truncate `drm.log` entries containing `miui_mod_icons`. `IconCustomizer` natively reads `/product/media/theme/miui_mod_icons/` mounted by the module, which `ThemeReceiver-drm` never scans.
* **WebUI Diagnostics (`module/webroot/index.html`):**
  * Expanded `I18N` from 5 to all **20 languages** (`en`, `ru`, `zh`, `zh_tw`, `es`, `pt`, `id`, `tr`, `hi`, `ar`, `vi`, `th`, `de`, `fr`, `it`, `pl`, `uk`, `ja`, `ko`, `fa`) with full index parity (0–35) and automatic RTL (`dir="rtl"`) for `ar`/`fa`.
  * Updated Rust/Flutter runtime check to detect the system runtime on HyperOS 4 (`launcherMode=rust_flutter`, `rust.runtime_version`, `init.svc.hyos_spawner`).
  * Added **Theme DRM Guard** diagnostic check confirming no conflicting `/data/system/theme/miui_mod_icons` remains.
* **Documentation (`README.md` & `docs/README.*.md`):**
  * Updated all 20 READMEs to reflect native system Rust/Flutter runtime on HOS4 (`~157 MB` vs `~97 MB`), the standalone `$` support button on the module card + WebUI diagnostics, and added **FAQ #4** explaining the unlock reload spinner fix.

## 2026-12-22 — Full 20-Language Documentation & Auto-Updater Sync
* **Localized Documentation (`docs/README.*.md`):**
  * Translated all 19 localized README files (`ru`, `uk`, `pl`, `de`, `fr`, `es`, `pt-BR`, `it`, `tr`, `id`, `zh-CN`, `zh-TW`, `ja`, `ko`, `vi`, `th`, `hi`, `ar`, `fa`) to full parity with `README.md` (all comparison tables, installation steps, Hybrid-Mount notes, Multilingual Installer, Support section, 3 FAQ items, SEO tags, and `HOS4_8.01.03.1383` release tag).
* **Auto-Updater (`tools/auto_update_launcher.py`):**
  * Updated the release script to propagate new `HOS4_*` version tags across all `docs/README.*.md` files in addition to `README.md`.

## HOS4_8.01.03.1383 (2026-12-21)
* **HyperOS 4 Branch (`update.json`):**
  * Updated CN HyperOS Launcher to `8.01.03.1383` (`RELEASE-8.01.03.1383-261207-12101349-R`, `versionCode: 801031383`).

## HOS4_8.01.03.1036 (2026-12-21)
* **Autonomous GitHub Actions Auto-Updater (`.github/workflows/auto-update.yml`):**
  * Added scheduled workflow (every 6 hours + manual `workflow_dispatch`) that runs `tools/auto_update_launcher.py --publish` in the cloud, falling back to the current `update.json` release ZIP when no local base archive is present.
* **HyperOS 4 Branch (`update.json`):**
  * Updated CN HyperOS Launcher to `8.01.03.1036` (`RELEASE-8.01.03.1036-261123-12141725-R`, `versionCode: 801031036`).

## 2026-12-21 — Standalone Donate Page, Terminal-Only Action & WebUI Fixes
* **Slimmer HOS4 Package (`tools/repack_release.py`):**
  * Excluded bundled Rust/Flutter runtime files (`.rust_runtime`, `hyperos.rustruntime_v5.xml`, `hyperos.rustruntime.jar`, `libhyper_os_flutter.so`) from the HOS4 release ZIP, as HyperOS 4 Global ROMs already ship `hyperos.rustruntime.v3` / `v5` natively.
* **Standalone Support Page (`docs/donate.html`):**
  * Added an animated Xiaomi HyperOS-style aurora mesh-gradient background with frosted-glass cards (`backdrop-filter: blur`) to both `webroot/index.html` and `docs/donate.html`.
  * Created a dedicated, standalone light-theme support page hosted via GitHub Pages (`https://3114asi.github.io/POCOCNLauncher/donate.html`) with live-synced payment details from `donate.json`, interactive contribution tiers, one-tap copy, and full **20-language** localization (including RTL for `ar`/`fa`).
  * Updated `donate=` in `module.prop` (`module.prop.in`) to open this dedicated page instead of the GitHub repository markdown view.
* **Terminal-Only `action.sh`:**
  * Removed automatic `am start` browser redirect from `action.sh` so the first module button prints status and payment details cleanly in the root manager terminal.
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
* **Autonomous GitHub Actions Auto-Updater (`.github/workflows/auto-update.yml`):**
  * Added scheduled workflow (every 6 hours + manual `workflow_dispatch`) that runs `tools/auto_update_launcher.py --publish` in the cloud, falling back to the current `update.json` release ZIP when no local base archive is present.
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
