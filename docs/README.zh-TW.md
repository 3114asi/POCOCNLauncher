<div align="center">

# 🚀 POCOCNLauncher — POCO 官方澎湃 OS 中國版桌面

**在 HyperOS 3 與 HyperOS 4 上，用流暢且功能豐富的中國版澎湃 OS 系統桌面（`com.miui.home`）取代精簡版國際版 POCO 桌面。**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **使用您的語言閱讀（20 種語言）：**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · **繁體中文** · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — 在國際版 HyperOS 上使用小米中國版桌面" width="640" />

</div>

---

## ✨ 為什麼需要 POCOCNLauncher？

如果您在 Global、EEA 或 RU 版 HyperOS ROM 上使用 **POCO** 智慧型手機（POCO F9 / F9 Pro / F9 Ultra、F8 / F8 Pro / F8 Ultra、F7、F6、X8 / X8 Pro、X7、M8 系列等），您一定知道與小米旗艦級 **澎湃 OS 系統桌面**（`com.miui.home`）相比，**POCO 桌面**（`com.mi.android.globallauncher`）受到了大幅精簡：

* 🐌 **缺少旗艦級動畫** — 沒有流暢的應用程式開啟/關閉物理動效，沒有模糊/毛玻璃轉場效果，自訂選項也較少。
* 📁 **資料夾與版面受限** — 不支援超大 XXL 資料夾、進階圖示大小調整以及堆疊/iOS 風格最近工作。
* 🎨 **國際版圖示邊框** — 第三方圖示周圍帶有不美觀的白色/彩色邊框，而非簡潔的中國版澎湃 OS 圖示。
* ⚠️ **手動安裝 APK 會失敗** — 手動安裝 `MiuiHome.apk` 會因 `INSTALL_FAILED_CONFLICTING_PROVIDER`、缺少 `priv-app` 權限或手勢導航（最近工作）損壞而閃退。

**POCOCNLauncher** 作為一款乾淨的免修改系統分區（systemless）Root 模組，**一鍵**解決上述所有問題 — **無需刷機，且 100% 可還原！**

---

## 🔥 核心特色

| 功能 | 原廠 POCO 桌面 | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **應用程式開啟與關閉物理動效** | 基礎 | ✨ **旗艦級 HyperOS 流暢動畫** |
| **最近工作 / 工作管理員** | 縱向 / 基礎 | 📱 **堆疊（iOS 風格）、橫向與網格** |
| **超級資料夾（XXL / 2x2 / 3x3）** | ❌ 受限 | ✅ **完整支援** |
| **中國版圖示與預設主題** | 白色邊框 | 🎨 **簡潔官方中國版圖示（無邊框）** |
| **手勢導航與最近工作覆蓋層** | 原廠 | ✅ **自動設定（`ro.miui.product.home`）** |
| **Root 管理器支援** | — | 🛡️ **Magisk、KernelSU、KSU-Next 與 APatch** |
| **一鍵模組更新** | — | 🔄 **內建 `updateJson` 自動更新** |
| **安裝程式語言** | — | 🌍 **自動偵測系統語言（20 種語言）** |

---

## 📦 版本區分：HyperOS 3 與 HyperOS 4

HyperOS 3 與 HyperOS 4 使用完全不同的桌面架構，因此 **POCOCNLauncher** 維護了兩個專用發佈分支，並採用官方桌面 APK 的精確版本號：

| 分支 | 版本格式 | 目前版本 | 架構 | 目標系統 |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter**（系統執行環境） | Android 17 / HyperOS 4 Global、EEA、RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX**（HOS3 最終穩定版） | Android 15–16 / HyperOS 3 Global、EEA、RU |

> 🔄 **智慧分支自動更新：**
> * 安裝 **`HOS4_*`** 會設定 `update.json` — 在 KernelSU / Magisk / APatch 中點擊 **更新** 時，只會取得更新的 **HyperOS 4** 版本。
> * 安裝 **`HOS3_*`** 會設定 `update-hos3.json` — 在點擊 **更新** 時，可安全地維持在 **HyperOS 3** 分支！

---

## 📥 下載與安裝

### 1. 下載適合您 ROM 的 ZIP 壓縮檔
👉 前往 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) 下載：
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — 適用於 **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — 適用於 **HyperOS 3**

### 2. 在您的 Root 管理器中刷入
* **Magisk / APatch：** 開啟管理器 → **模組** → **從儲存空間安裝** → 選擇 ZIP 檔案 → **重新啟動**。
* **KernelSU / KernelSU-Next：**
  1. *（建議 KSU-Next 使用者）* 確保已安裝 **Hybrid-Mount**（或 OverlayFS）等元模組（metamodule），以便 `/product/priv-app` 能夠正確掛載。
  2. 開啟 KernelSU → **模組** → **安裝** → 選擇 ZIP 檔案 → **重新啟動**。
  3. 首次開機時，模組會自動將 `com.miui.home` 設為預設的 `HOME` 角色，並在 KSU 中為 `com.miui.home` 設定 `umount_modules=false`！

> ⚠️ **Hybrid-Mount 使用者更新注意事項：** 更新模組後，請在重新啟動前執行 `sync; sync`（或重新啟動兩次），以確保 F2FS 乾淨地寫入所有已掛載的 APK 檔案。

### 3. 如何解除安裝 / 還原 POCO 桌面
想換回原廠桌面嗎？只需在 Magisk / KernelSU / APatch 中 **停用或移除** `POCO CN Launcher` 並 **重新啟動** 即可。您原本的 POCO 桌面將立即還原，不會留下任何殘留變更。

---

<a id="multilingual-installer"></a>
## 🌍 多語言安裝程式

在安裝過程中，`customize.sh` 會自動偵測您手機的系統語系（`persist.sys.locale` / `ro.product.locale`），並以您的母語顯示所有狀態訊息、警告與說明（支援 **20 種語言**，預設回退為英文）：
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 贊助本專案

每個版本的背後都是數十小時的心血：提取官方中國版 HyperOS 4/3 韌體、適配 Rust/Flutter 執行環境、測試 Magisk/KernelSU/APatch 相容性以及維護 20 種語言 — **100% 免費且完全無廣告**。

> 💭 *即使是一點小小的贊助，也不僅僅是一筆轉帳 — 而是對流暢旗艦動畫每天在您螢幕上帶來愉悅的肯定，也是推動我們更快發佈新 HyperOS 更新的最大動力。*

* 💳 **國際信用卡（Mastercard）：** `5324 1030 0026 8490` *（俄羅斯境外）*
* 💳 **俄羅斯銀行卡（МИР）：** `2204 3206 8152 8073` *（俄羅斯境內）*
* 📱 **模組內檢視：** 點擊模組卡片上的 **WebUI** 按鈕（緊鄰更新按鈕左側），開啟**淺色主題診斷視窗**（檢查 Hybrid-Mount、`com.miui.home`、HOME 角色、`umount_modules`、Rust 執行環境與 Theme DRM 防護）；點擊卡片上的 **`$`** 按鈕（或 WebUI 中的 `DONATE.md`）即可開啟獨立贊助頁！
* 📄 **完整詳情：** [DONATE.md](../DONATE.md)（付款方式透過 [`donate.json`](../donate.json) 同步）。

---

## ❓ 常見問題 (FAQ)

<details>
<summary><b>它支援 POCO F9 / F8 / F7 / F6 / X8 Pro / M8 嗎？</b></summary>

是的！它專為運行 Global、EEA、RU、ID、TR 或 TW 版 HyperOS 3 / HyperOS 4 ROM 的 POCO 裝置設計。它以 systemless 方式隱藏 `MiLauncherGlobal`，並注入帶有正確 `privapp-permissions` 與最近工作覆蓋層的 `HyperOSLauncher`（`com.miui.home`）。
</details>

<details>
<summary><b>為什麼 HyperOS 4（約 157 MB）比 HyperOS 3（約 97 MB）更大？</b></summary>

從 HyperOS 4 開始，小米將系統桌面的部分模組遷移至 **Rust/Flutter** 引擎。`HyperOSLauncher.apk` 內含 AOT 編譯的原生函式庫（`libapp.so` + `libapp_launcher.so`，約 61 MB）以及陸版 HyperOS 4 主題/圖示資源，並直接使用系統內建的 `hyperos.rustruntime.v5`。
</details>

<details>
<summary><b>KernelSU / Magisk 中的「更新」按鈕可以使用嗎？</b></summary>

可以！每個版本都包含直接指向 `update.json`（HOS4）或 `update-hos3.json`（HOS3）的 `updateJson`。每當有新版本桌面發佈時，只需在 Root 管理器中點擊 **更新** 即可。
</details>

<details>
<summary><b>為什麼長時間待機後解鎖，桌面有時會出現載入/重新整理轉圈？</b></summary>

這**不是** HyperOS 的正常行為。在 HyperOS 4（`com.miui.home` `8.01.*` Rust/Flutter）上，舊腳本遺留在 `/data/system/theme/miui_mod_icons` 的未簽名檔案會每約 8 小時觸發小米的 `ThemeReceiver-drm` 驗證（`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`），導致下次解鎖時 Flutter 引擎被迫卸載並重載。**POCOCNLauncher** 現已在安裝、每次開機以及 **Action** / **WebUI** 中自動清理並防護該問題，同時保留 `/product/media/theme/miui_mod_icons/` 中的官方陸版圖示。
</details>

---

<details>
<summary>🔍 <b>關鍵字與標籤 (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
