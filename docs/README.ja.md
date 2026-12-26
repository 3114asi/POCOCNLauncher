<div align="center">

# 🚀 POCOCNLauncher — POCO 公式 HyperOS 中国版ランチャー

**HyperOS 3 および HyperOS 4 上で、機能制限されたグローバル版 POCO ランチャーを、滑らかで高機能な中国版 HyperOS システムランチャー（`com.miui.home`）に置き換えます。**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **お好みの言語で読む（20 言語）：**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · **日本語** · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — グローバル版 HyperOS で Xiaomi 中国版ランチャーを使用" width="640" />

</div>

---

## ✨ なぜ POCOCNLauncher が必要なのか？

Global、EEA、または RU 版 HyperOS ROM を搭載した **POCO** スマートフォン（POCO F9 / F9 Pro / F9 Ultra、F8 / F8 Pro / F8 Ultra、F7、F6、X8 / X8 Pro、X7、M8 シリーズなど）をお使いなら、Xiaomi のフラッグシップ **HyperOS システムランチャー**（`com.miui.home`）と比べて **POCO ランチャー**（`com.mi.android.globallauncher`）が大きく制限されていることをご存知でしょう：

* 🐌 **フラッグシップアニメーションの欠如** — 滑らかなアプリ開閉の物理演算や、ブラー/ガラス風のトランジションがなく、カスタマイズ項目も少なくなっています。
* 📁 **フォルダとレイアウトの制限** — 拡大 XXL フォルダ、高度なアイコンサイズ調整、スタック/iOS 風の最近のアプリ（Recents）表示が使えません。
* 🎨 **グローバル版のアイコン枠** — クリーンな中国版 HyperOS アイコンではなく、サードパーティ製アイコンの周りに不格好な白や色の付いた枠が表示されます。
* ⚠️ **手動での APK インストールは失敗する** — `MiuiHome.apk` を手動でインストールすると、`INSTALL_FAILED_CONFLICTING_PROVIDER` や `priv-app` 権限不足、ジェスチャーナビゲーション（最近のアプリ）の破損によりクラッシュします。

**POCOCNLauncher** は、システム領域を変更しないクリーンなシステムレス Root モジュールとして **ワンクリック** でこれらすべてを解決します — **ROM の焼き直しは不要で、100% 元に戻せます！**

---

## 🔥 主な機能

| 機能 | 純正 POCO ランチャー | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **アプリ開閉の物理アニメーション** | 基本 | ✨ **フラッグシップ HyperOS の滑らかなアニメーション** |
| **最近のアプリ / タスクマネージャー** | 縦スクロール / 基本 | 📱 **スタック（iOS 風）、横並び、グリッド** |
| **スーパーフォルダ（XXL / 2x2 / 3x3）** | ❌ 制限あり | ✅ **完全対応** |
| **中国版アイコン＆デフォルトテーマ** | 白い枠あり | 🎨 **クリーンな公式中国版アイコン（枠なし）** |
| **ジェスチャーナビゲーション＆Recents オーバーレイ** | 純正 | ✅ **自動設定（`ro.miui.product.home`）** |
| **対応 Root マネージャー** | — | 🛡️ **Magisk、KernelSU、KSU-Next、APatch** |
| **ワンタップモジュール更新** | — | 🔄 **組み込み `updateJson` 自動アップデート** |
| **インストーラー言語** | — | 🌍 **システム言語を自動検出（20 言語）** |

---

## 📦 バージョン体系：HyperOS 3 vs HyperOS 4

HyperOS 3 と HyperOS 4 ではランチャーのアーキテクチャが完全に異なるため、**POCOCNLauncher** は公式ランチャー APK の正確なバージョンを使用した 2 つの専用リリースブランチを維持しています：

| ブランチ | バージョン形式 | 最新リリース | アーキテクチャ | 対象システム |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter**（システムランタイム） | Android 17 / HyperOS 4 Global、EEA、RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX**（HOS3 最終安定ビルド） | Android 15–16 / HyperOS 3 Global、EEA、RU |

> 🔄 **スマートブランチ自動更新：**
> * **`HOS4_*`** をインストールすると `update.json` が設定され、KernelSU / Magisk / APatch で **更新** を押した際に新しい **HyperOS 4** リリースのみを取得します。
> * **`HOS3_*`** をインストールすると `update-hos3.json` が設定され、**更新** を押しても安全に **HyperOS 3** ブランチを維持します！

---

## 📥 ダウンロードとインストール

### 1. お使いの ROM に合った ZIP をダウンロード
👉 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) にアクセスしてダウンロードしてください：
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — **HyperOS 4** 用
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — **HyperOS 3** 用

### 2. Root マネージャーでフラッシュ
* **Magisk / APatch：** マネージャーを開く → **モジュール** → **ストレージからインストール** → ZIP を選択 → **再起動**。
* **KernelSU / KernelSU-Next：**
  1. *（KSU-Next 推奨）* `/product/priv-app` が正しくマウントされるよう、**Hybrid-Mount**（または OverlayFS）などのメタモジュールがインストールされていることを確認してください。
  2. KernelSU を開く → **モジュール** → **インストール** → ZIP を選択 → **再起動**。
  3. 初回起動時、モジュールは自動的に `com.miui.home` をデフォルトの `HOME` ロールに設定し、KSU で `com.miui.home` に対して `umount_modules=false` を設定します！

> ⚠️ **Hybrid-Mount ユーザーのアップデート時の注意：** モジュールを更新した後、F2FS がマウントされたすべての APK ファイルを確実にフラッシュするため、再起動前に `sync; sync` を実行（または 2 回再起動）してください。

### 3. アンインストール / POCO ランチャーを元に戻す方法
元に戻したいですか？Magisk / KernelSU / APatch で `POCO CN Launcher` を **無効化または削除** して **再起動** するだけです。元の POCO ランチャーが即座に復元され、余計な変更は一切残りません。

---

<a id="multilingual-installer"></a>
## 🌍 多言語インストーラー

インストール中、`customize.sh` はスマートフォンのシステムロケール（`persist.sys.locale` / `ro.product.locale`）を自動検出し、すべてのステータスメッセージ、警告、手順をあなたの母国語で表示します（**20 言語**対応、フォールバックは英語）：
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 プロジェクトを支援する

すべてのリリースの裏には、公式中国版 HyperOS 4/3 ファームウェアの抽出、Rust/Flutter ランタイムの移植、Magisk/KernelSU/APatch 互換性のテスト、そして 20 言語のメンテナンスといった何十時間もの作業があります — **100% 無料かつ広告ゼロ** で提供しています。

> 💭 *ささやかなご支援であっても、それは単なる送金ではありません — 滑らかなフラッグシップアニメーションが毎日あなたの画面に喜びをもたらしているというサインであり、新しい HyperOS アップデートをより早くお届けするための最大の原動力です。*

* 💳 **国際カード（Mastercard）：** `5324 1030 0026 8490` *（ロシア国外）*
* 💳 **ロシア国内カード（МИР）：** `2204 3206 8152 8073` *（ロシア国内）*
* 📱 **モジュール内：** モジュールカードの **WebUI** ボタン（更新ボタンの左側）で**ライトテーマ診断画面**（Hybrid-Mount、`com.miui.home`、HOME 役割、`umount_modules`、Rust ランタイム、Theme DRM 保護）を開き、カードの **`$`** ボタン（または WebUI 内の `DONATE.md`）でサポートページを開けます。
* 📄 **詳細情報：** [DONATE.md](../DONATE.md)（支払い方法は [`donate.json`](../donate.json) 経由で同期されています）。

---

## ❓ よくある質問 (FAQ)

<details>
<summary><b>POCO F9 / F8 / F7 / F6 / X8 Pro / M8 で動作しますか？</b></summary>

はい！Global、EEA、RU、ID、TR、または TW 版の HyperOS 3 / HyperOS 4 ROM を搭載した POCO デバイス向けに設計されています。`MiLauncherGlobal` をシステムレスで非表示にし、適切な `privapp-permissions` と Recents オーバーレイを備えた `HyperOSLauncher`（`com.miui.home`）を組み込みます。
</details>

<details>
<summary><b>なぜ HyperOS 4（約 157 MB）は HyperOS 3（約 97 MB）より大きいのですか？</b></summary>

HyperOS 4 から Xiaomi はランチャーの一部を **Rust/Flutter** に移行しました。`HyperOSLauncher.apk` には AOT コンパイル済みネイティブライブラリ（`libapp.so` + `libapp_launcher.so`、約 61 MB）と CN テーマ／アイコンが含まれ、ROM 内蔵の `hyperos.rustruntime.v5` を使用します。
</details>

<details>
<summary><b>KernelSU / Magisk の「更新」ボタンは機能しますか？</b></summary>

はい！すべてのリリースには `update.json`（HOS4）または `update-hos3.json`（HOS3）を直接指す `updateJson` が含まれています。新しいランチャーバージョンがリリースされたら、Root マネージャー内で **更新** をタップするだけです。
</details>

<details>
<summary><b>長時間スリープ後にロック解除するとデスクトップの読み込みスピナーが出た理由は？</b></summary>

これは**正常な動作ではありません**。HyperOS 4（`com.miui.home` `8.01.*` Rust/Flutter）では、古い未署名ファイルが `/data/system/theme/miui_mod_icons` に残っていると約 8 時間ごとに `ThemeReceiver-drm`（`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`）が発火し、ロック解除時に Flutter エンジンが再読み込みされます。**POCOCNLauncher** はインストール時、毎回の起動時、および **Action** / **WebUI** で自動清掃・保護します。
</details>

---

<details>
<summary>🔍 <b>キーワード＆タグ (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
