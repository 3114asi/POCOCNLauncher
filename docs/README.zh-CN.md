<div align="center">

# 🚀 POCOCNLauncher — POCO 官方澎湃 OS 国行桌面

**在 HyperOS 3 和 HyperOS 4 上，用流畅且功能丰富的中国版澎湃 OS 系统桌面（`com.miui.home`）替换精简版国际版 POCO 桌面。**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **使用您的语言阅读（20 种语言）：**
[English](../README.md) · [Русский](README.ru.md) · **简体中文** · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — 在国际版 HyperOS 上使用小米国行桌面" width="640" />

</div>

---

## ✨ 为什么需要 POCOCNLauncher？

如果您在 Global、EEA 或 RU 版 HyperOS ROM 上使用 **POCO** 智能手机（POCO F9 / F9 Pro / F9 Ultra、F8 / F8 Pro / F8 Ultra、F7、F6、X8 / X8 Pro、X7、M8 系列等），您一定知道与小米旗舰级 **澎湃 OS 系统桌面**（`com.miui.home`）相比，**POCO 桌面**（`com.mi.android.globallauncher`）受到了严重精简：

* 🐌 **缺少旗舰级动画** — 没有流畅的应用打开/关闭物理动效，没有模糊/毛玻璃过渡效果，自定义选项也更少。
* 📁 **文件夹与布局受限** — 不支持超大 XXL 文件夹、高级图标大小调节以及堆叠/iOS 风格最近任务。
* 🎨 **国际版图标边框** — 第三方图标周围带有丑陋的白色/彩色边框，而不是简洁的中国版澎湃 OS 图标。
* ⚠️ **手动安装 APK 会失败** — 手动安装 `MiuiHome.apk` 会因 `INSTALL_FAILED_CONFLICTING_PROVIDER`、缺少 `priv-app` 权限或手势导航（最近任务）损坏而崩溃。

**POCOCNLauncher** 作为一款干净的免系统修改（systemless）Root 模块，**一键**解决以上所有问题 — **无需刷机，且 100% 可逆！**

---

## 🔥 核心特性

| 功能 | 原厂 POCO 桌面 | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **应用打开与关闭物理动效** | 基础 | ✨ **旗舰级 HyperOS 流畅动画** |
| **最近任务 / 任务管理器** | 纵向 / 基础 | 📱 **堆叠（iOS 风格）、横向与网格** |
| **超级文件夹（XXL / 2x2 / 3x3）** | ❌ 受限 | ✅ **完整支持** |
| **国行图标与默认主题** | 白色边框 | 🎨 **简洁官方国行图标（无边框）** |
| **手势导航与最近任务覆盖层** | 原厂 | ✅ **自动配置（`ro.miui.product.home`）** |
| **Root 管理器支持** | — | 🛡️ **Magisk、KernelSU、KSU-Next 与 APatch** |
| **一键模块更新** | — | 🔄 **内置 `updateJson` 自动更新** |
| **安装器语言** | — | 🌍 **自动检测系统语言（20 种语言）** |

---

## 📦 版本区分：HyperOS 3 与 HyperOS 4

HyperOS 3 和 HyperOS 4 使用完全不同的桌面架构，因此 **POCOCNLauncher** 维护了两个专用发布分支，并使用官方桌面 APK 的精确版本号：

| 分支 | 版本格式 | 当前版本 | 架构 | 目标系统 |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter**（系统运行时） | Android 17 / HyperOS 4 Global、EEA、RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX**（HOS3 最终稳定版） | Android 15–16 / HyperOS 3 Global、EEA、RU |

> 🔄 **智能分支自动更新：**
> * 安装 **`HOS4_*`** 会配置 `update.json` — 在 KernelSU / Magisk / APatch 中点击 **更新** 时，只会获取更新的 **HyperOS 4** 版本。
> * 安装 **`HOS3_*`** 会配置 `update-hos3.json` — 点击 **更新** 时，可安全地停留在 **HyperOS 3** 分支！

---

## 📥 下载与安装

### 1. 下载适合您 ROM 的 ZIP 压缩包
👉 前往 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) 下载：
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — 适用于 **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — 适用于 **HyperOS 3**

### 2. 在您的 Root 管理器中刷入
* **Magisk / APatch：** 打开管理器 → **模块** → **从本地安装** → 选择 ZIP 文件 → **重启**。
* **KernelSU / KernelSU-Next：**
  1. *（推荐 KSU-Next 用户）* 确保已安装 **Hybrid-Mount**（或 OverlayFS）等元模块（metamodule），以便 `/product/priv-app` 能够正确挂载。
  2. 打开 KernelSU → **模块** → **安装** → 选择 ZIP 文件 → **重启**。
  3. 首次开机时，模块会自动将 `com.miui.home` 设为默认的 `HOME` 角色，并在 KSU 中为 `com.miui.home` 配置 `umount_modules=false`！

> ⚠️ **Hybrid-Mount 用户更新注意事项：** 更新模块后，请在重启前执行 `sync; sync`（或连续重启两次），以确保 F2FS 干净地刷新所有已挂载的 APK 文件。

### 3. 如何卸载 / 恢复 POCO 桌面
想换回原厂桌面？只需在 Magisk / KernelSU / APatch 中 **禁用或移除** `POCO CN Launcher` 并 **重启** 即可。您的原版 POCO 桌面将立即恢复，不留任何残留更改。

---

<a id="multilingual-installer"></a>
## 🌍 多语言安装器

在安装过程中，`customize.sh` 会自动检测您手机的系统区域设置（`persist.sys.locale` / `ro.product.locale`），并以您的母语输出所有状态信息、警告和说明（支持 **20 种语言**，默认回退为英语）：
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 支持本项目

每个版本的背后都是数十小时的付出：提取官方国行 HyperOS 4/3 固件、适配 Rust/Flutter 运行时、测试 Magisk/KernelSU/APatch 兼容性以及维护 20 种语言 — **100% 免费且零广告**。

> 💭 *哪怕是一点小小的支持，也不仅仅是一笔转账 — 而是对流畅旗舰动画每天在您屏幕上带来愉悦的认可，也是推动我们更快发布新 HyperOS 更新的最大动力。*

* 💳 **国际银行卡（Mastercard）：** `5324 1030 0026 8490` *（俄罗斯境外）*
* 💳 **俄罗斯银行卡（МИР）：** `2204 3206 8152 8073` *（俄罗斯境内）*
* 📱 **模块内入口：** 点击模块卡片上的 **WebUI** 按钮（紧邻更新按钮左侧），打开**浅色主题诊断窗口**（检查 Hybrid-Mount、`com.miui.home`、HOME 角色、`umount_modules`、Rust 运行时与 Theme DRM 防护）；点击卡片上的 **`$`** 按钮（或 WebUI 中的 `DONATE.md`）即可打开独立赞赏页！
* 📄 **完整详情：** [DONATE.md](../DONATE.md)（付款方式通过 [`donate.json`](../donate.json) 同步）。

---

## ❓ 常见问题 (FAQ)

<details>
<summary><b>它支持 POCO F9 / F8 / F7 / F6 / X8 Pro / M8 吗？</b></summary>

是的！它专为运行 Global、EEA、RU、ID、TR 或 TW 版 HyperOS 3 / HyperOS 4 ROM 的 POCO 设备设计。它以 systemless 方式隐藏 `MiLauncherGlobal`，并注入带有正确 `privapp-permissions` 和最近任务覆盖层的 `HyperOSLauncher`（`com.miui.home`）。
</details>

<details>
<summary><b>为什么 HyperOS 4（约 157 MB）比 HyperOS 3（约 97 MB）更大？</b></summary>

从 HyperOS 4 开始，小米将系统桌面的部分模块迁移至 **Rust/Flutter** 引擎。`HyperOSLauncher.apk` 内含 AOT 编译的原生库（`libapp.so` + `libapp_launcher.so`，约 61 MB）以及国行 HyperOS 4 主题/图标资源，并直接调用系统内置的 `hyperos.rustruntime.v5`。
</details>

<details>
<summary><b>KernelSU / Magisk 中的“更新”按钮能用吗？</b></summary>

可以！每个版本都包含直接指向 `update.json`（HOS4）或 `update-hos3.json`（HOS3）的 `updateJson`。每当有新版本桌面发布时，只需在 Root 管理器中点击 **更新** 即可。
</details>

<details>
<summary><b>为什么长时间待机后解锁，桌面有时会出现加载/刷新转圈？</b></summary>

这**不是** HyperOS 的正常现象。在 HyperOS 4（`com.miui.home` `8.01.*` Rust/Flutter）上，旧脚本遗留在 `/data/system/theme/miui_mod_icons` 的未签名文件会每约 8 小时触发小米的 `ThemeReceiver-drm` 校验（`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`），导致下次解锁时 Flutter 引擎被迫销毁并重新加载。**POCOCNLauncher** 现已在安装、每次开机以及 **Action** / **WebUI** 中自动清理并防护该问题，同时保留 `/product/media/theme/miui_mod_icons/` 中的官方国行图标。
</details>

---

<details>
<summary>🔍 <b>关键词与标签 (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
