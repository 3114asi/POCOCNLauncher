<div align="center">

# 🚀 POCOCNLauncher — Launcher Resmi HyperOS CN untuk POCO

**Gantikan POCO Launcher Global yang terbatas dengan Launcher Sistem HyperOS Tiongkok yang mulus dan kaya fitur (`com.miui.home`) di HyperOS 3 & HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Baca dalam bahasa Anda (20 Bahasa):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · **Bahasa Indonesia** · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Launcher Xiaomi CN di HyperOS Global" width="640" />

</div>

---

## ✨ Mengapa Anda Membutuhkan POCOCNLauncher?

Jika Anda menggunakan ponsel **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, seri M8, dll.) dengan ROM HyperOS Global, EEA, atau RU, Anda pasti tahu bahwa **POCO Launcher** (`com.mi.android.globallauncher`) sangat terbatas dibandingkan **Launcher Sistem HyperOS** flagship milik Xiaomi (`com.miui.home`):

* 🐌 **Animasi flagship hilang** — tidak ada fisika buka/tutup aplikasi yang mulus, tidak ada transisi blur/kaca, dan opsi kustomisasi lebih sedikit.
* 📁 **Folder & tata letak terbatas** — tidak ada folder besar XXL, tidak ada pengaturan ukuran ikon lanjutan, dan tidak ada Recents bertumpuk (gaya iOS).
* 🎨 **Bingkai ikon Global** — bingkai putih/berwarna yang jelek di sekitar ikon pihak ketiga, bukan ikon HyperOS Tiongkok yang bersih.
* ⚠️ **Instalasi APK manual gagal** — memasang `MiuiHome.apk` secara manual mengalami crash dengan `INSTALL_FAILED_CONFLICTING_PROVIDER`, izin `priv-app` hilang, atau navigasi gestur (Recents) rusak.

**POCOCNLauncher** menyelesaikan semua ini dalam **satu klik** sebagai modul root systemless yang bersih — **tanpa perlu flash ROM, dan 100% dapat dikembalikan!**

---

## 🔥 Fitur Utama

| Fitur | POCO Launcher Bawaan | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Fisika Buka & Tutup Aplikasi** | Dasar | ✨ **Animasi Mulus Flagship HyperOS** |
| **Recents / Pengelola Tugas** | Vertikal / Dasar | 📱 **Bertumpuk (gaya iOS), Horizontal & Kisi** |
| **Folder Super (XXL / 2x2 / 3x3)** | ❌ Terbatas | ✅ **Dukungan Penuh** |
| **Ikon CN & Tema Bawaan** | Bingkai putih | 🎨 **Ikon Resmi CN Bersih (Tanpa Bingkai)** |
| **Navigasi Gestur & Overlay Recents** | Bawaan | ✅ **Dikonfigurasi Otomatis (`ro.miui.product.home`)** |
| **Dukungan Manajer Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next & APatch** |
| **Pembaruan Modul Sekali Ketuk** | — | 🔄 **Pembaruan Otomatis Bawaan `updateJson`** |
| **Bahasa Pemasang** | — | 🌍 **Deteksi Bahasa Sistem Otomatis (20 Bahasa)** |

---

## 📦 Versi: HyperOS 3 vs HyperOS 4

HyperOS 3 dan HyperOS 4 menggunakan arsitektur launcher yang sama sekali berbeda, sehingga **POCOCNLauncher** mempertahankan dua cabang rilis khusus menggunakan versi persis dari APK launcher resmi:

| Cabang | Format Versi | Rilis Saat Ini | Arsitektur | Sistem Target |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (runtime sistem) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Build stabil final HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Pembaruan Otomatis Cabang Cerdas:**
> * Memasang **`HOS4_*`** mengonfigurasi `update.json` — menekan **Perbarui** di KernelSU / Magisk / APatch hanya akan mengambil rilis **HyperOS 4** yang lebih baru.
> * Memasang **`HOS3_*`** mengonfigurasi `update-hos3.json` — menekan **Perbarui** menjaga Anda tetap aman di cabang **HyperOS 3**!

---

## 📥 Unduh & Pemasangan

### 1. Unduh ZIP yang tepat untuk ROM Anda
👉 Buka [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) dan unduh:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — untuk **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — untuk **HyperOS 3**

### 2. Flash di Manajer Root Anda
* **Magisk / APatch:** Buka Manajer → **Modul** → **Pasang dari penyimpanan** → pilih ZIP → **Mulai ulang**.
* **KernelSU / KernelSU-Next:**
  1. *(Direkomendasikan untuk KSU-Next)* Pastikan metamodul seperti **Hybrid-Mount** (atau OverlayFS) terpasang agar `/product/priv-app` ter-mount dengan benar.
  2. Buka KernelSU → **Modul** → **Pasang** → pilih ZIP → **Mulai ulang**.
  3. Pada boot pertama, modul secara otomatis menetapkan `com.miui.home` sebagai peran `HOME` bawaan Anda dan mengonfigurasi `umount_modules=false` untuk `com.miui.home` di KSU!

> ⚠️ **Catatan untuk pengguna Hybrid-Mount saat memperbarui:** Setelah memperbarui modul, jalankan `sync; sync` sebelum memulai ulang (atau mulai ulang dua kali) untuk memastikan F2FS menyimpan semua file APK yang ter-mount dengan bersih.

### 3. Cara Menghapus / Memulihkan POCO Launcher
Ingin kembali? Cukup **nonaktifkan atau hapus** `POCO CN Launcher` di Magisk / KernelSU / APatch lalu **mulai ulang**. POCO Launcher asli Anda akan segera dipulihkan tanpa ada sisa perubahan apa pun.

---

<a id="multilingual-installer"></a>
## 🌍 Pemasang Multibahasa

Selama pemasangan, `customize.sh` secara otomatis mendeteksi lokal sistem ponsel Anda (`persist.sys.locale` / `ro.product.locale`) dan mencetak semua pesan status, peringatan, dan instruksi dalam bahasa ibu Anda (**20 bahasa**, dengan bahasa Inggris sebagai cadangan):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Dukung Proyek Ini

Di balik setiap rilis terdapat puluhan jam kerja: mengekstrak firmware resmi CN HyperOS 4/3, mengadaptasi runtime Rust/Flutter, menguji kompatibilitas Magisk/KernelSU/APatch, dan memelihara 20 bahasa — **100% gratis dan tanpa iklan**.

> 💭 *Kontribusi kecil sekalipun bukan sekadar transfer — itu adalah sinyal bahwa animasi flagship yang mulus membawa kebahagiaan ke layar Anda setiap hari, serta motivasi terbaik untuk merilis pembaruan HyperOS baru lebih cepat.*

* 💳 **Kartu Internasional (Mastercard):** `5324 1030 0026 8490` *(di luar Rusia)*
* 💳 **Kartu Rusia (МИР):** `2204 3206 8152 8073` *(Rusia)*
* 📱 **Di Dalam Modul:** Ketuk **WebUI** pada kartu modul (sebelum Perbarui) untuk membuka **jendela diagnostik tema terang** (Hybrid-Mount, `com.miui.home`, peran HOME, `umount_modules`, runtime Rust, dan pelindung Theme DRM), serta ketuk **`$`** di kartu modul (atau `DONATE.md` di WebUI) untuk halaman dukungan.
* 📄 **Detail Lengkap:** [DONATE.md](../DONATE.md) (metode pembayaran disinkronkan melalui [`donate.json`](../donate.json)).

---

## ❓ Pertanyaan Umum (FAQ)

<details>
<summary><b>Apakah ini berfungsi di POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Ya! Modul ini dirancang untuk perangkat POCO yang menjalankan ROM HyperOS 3 / HyperOS 4 Global, EEA, RU, ID, TR, atau TW. Modul ini menyembunyikan `MiLauncherGlobal` secara systemless dan menyuntikkan `HyperOSLauncher` (`com.miui.home`) dengan `privapp-permissions` serta overlay Recents yang tepat.
</details>

<details>
<summary><b>Mengapa HyperOS 4 lebih besar (~157 MB) daripada HyperOS 3 (~97 MB)?</b></summary>

Sejak HyperOS 4, Xiaomi memigrasikan sebagian Launcher ke **Rust/Flutter**. `HyperOSLauncher.apk` berisi biner native AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) serta aset tema/ikon CN HyperOS 4, sambil memakai `hyperos.rustruntime.v5` bawaan ROM.
</details>

<details>
<summary><b>Apakah tombol "Perbarui" di KernelSU / Magisk berfungsi?</b></summary>

Ya! Setiap rilis menyertakan `updateJson` yang mengarah langsung ke `update.json` (HOS4) atau `update-hos3.json` (HOS3). Cukup ketuk **Perbarui** di dalam manajer root Anda setiap kali versi launcher baru dirilis.
</details>

<details>
<summary><b>Mengapa spinner pemuatan kadang muncul saat membuka kunci setelah lama tidak digunakan?</b></summary>

Spinner itu **bukan** perilaku normal HyperOS. Pada HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), file lama tanpa tanda tangan di `/data/system/theme/miui_mod_icons` memicu pemeriksaan `ThemeReceiver-drm` setiap ~8 jam (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), sehingga mesin Flutter memuat ulang saat dibuka. **POCOCNLauncher** kini otomatis membersihkannya saat instalasi, tiap boot, dan lewat **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Kata Kunci & Tag (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>