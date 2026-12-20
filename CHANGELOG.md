# Changelog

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
