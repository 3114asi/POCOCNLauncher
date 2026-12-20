<div align="center">

# 🚀 POCOCNLauncher — 适用于 POCO 设备的官方澎湃 OS 国行桌面

**在 HyperOS 3 和 HyperOS 4 国际版/俄版/欧版系统上，一键将精简版 POCO 桌面替换为流畅、功能完整的澎湃 OS 国行系统桌面 (`com.miui.home`)。**

[English](../README.md) · [Русский](README.ru.md) · **简体中文** · [Español](README.es.md) · [Bahasa Indonesia](README.id.md) · [Português](README.pt-BR.md) · [Türkçe](README.tr.md)

</div>

---

## ✨ 为什么需要 POCOCNLauncher？

国际版 POCO 手机预装的是精简版 **POCO Launcher** (`com.mi.android.globallauncher`)，缺少旗舰级应用打开/关闭动画、iOS 风格堆叠后台、大文件夹以及干净的国行图标。手动安装 `MiuiHome.apk` 会因权限和签名冲突导致闪退或手势失效。

**POCOCNLauncher** 通过无系统修改（Systemless）Root 模块一键解决所有问题，支持 **Magisk / KernelSU / KSU-Next / APatch**，随时可卸载恢复！

## 📦 版本分支（HyperOS 3 与 HyperOS 4）

| 分支 | 版本格式 | 当前版本 | 运行时 | 适用系统 |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<版本号>` | **`HOS4_8.01.03.1029`** | **Rust / Flutter** (内置运行库) | Android 17 / HyperOS 4 国际版 |
| **HyperOS 3** | `HOS3_<版本号>` | **`HOS3_7.50.06.2593`** | **Java / DEX** (HOS3 最终稳定版) | Android 15–16 / HyperOS 3 国际版 |

* 🔄 **支持在线一键更新：** `HOS4_*` 使用 `update.json`，`HOS3_*` 使用 `update-hos3.json`，在管理器中点击**更新**即可自动升级对应分支。
* 🌍 **多语言安装界面：** 安装脚本会自动识别系统语言（中文、俄语、英语、西班牙语、葡萄牙语、印尼语、土耳其语）。

## 📥 安装与还原

1. 前往 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) 下载对应系统的 ZIP 包。
2. 在 **Magisk / KernelSU / APatch** 中刷入模块并**重启手机**。
3. 如需恢复 POCO 桌面，在管理器中**禁用或卸载**本模块并重启即可。
