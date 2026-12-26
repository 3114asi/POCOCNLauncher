<div align="center">

# 🚀 POCOCNLauncher — POCO için Resmi HyperOS CN Başlatıcı

**Kısıtlı Global POCO Launcher'ı, HyperOS 3 ve HyperOS 4 üzerinde akıcı ve özellik dolu Çin HyperOS Sistem Başlatıcısı (`com.miui.home`) ile değiştirin.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Kendi dilinizde okuyun (20 dil):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · **Türkçe** · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Global HyperOS üzerinde Xiaomi CN Başlatıcı" width="640" />

</div>

---

## ✨ Neden POCOCNLauncher'a İhtiyacınız Var?

Global, EEA veya RU HyperOS ROM'lu bir **POCO** akıllı telefon (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, M8 serisi vb.) kullanıyorsanız, **POCO Launcher**'ın (`com.mi.android.globallauncher`) Xiaomi'nin amiral gemisi **HyperOS Sistem Başlatıcısı**na (`com.miui.home`) kıyasla ne kadar kısıtlı olduğunu bilirsiniz:

* 🐌 **Amiral gemisi animasyonları yok** — akıcı uygulama açılış/kapanış fiziği, bulanıklık/cam geçişleri ve pek çok özelleştirme seçeneği eksik.
* 📁 **Sınırlı klasörler ve düzen** — büyütülmüş XXL klasörler, gelişmiş simge boyutlandırma ve yığınlanmış (iOS tarzı) Son Uygulamalar yok.
* 🎨 **Global simge kenarlıkları** — temiz Çin HyperOS simgeleri yerine üçüncü taraf simgelerin etrafında çirkin beyaz/renkli çerçeveler.
* ⚠️ **Manuel APK kurulumu başarısız olur** — `MiuiHome.apk` dosyasını elle kurmak `INSTALL_FAILED_CONFLICTING_PROVIDER` hatasıyla çöker, `priv-app` izinleri eksik kalır veya hareketle gezinme (Son Uygulamalar) bozulur.

**POCOCNLauncher** tüm bunları temiz, systemless bir root modülü olarak **tek tıkla** çözer — **ROM flaşlamaya gerek yok ve %100 geri döndürülebilir!**

---

## 🔥 Temel Özellikler

| Özellik | Stok POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Uygulama Açılış ve Kapanış Fiziği** | Temel | ✨ **Amiral Gemisi HyperOS Akıcı Animasyonları** |
| **Son Uygulamalar / Görev Yöneticisi** | Dikey / Temel | 📱 **Yığınlanmış (iOS tarzı), Yatay ve Izgara** |
| **Süper Klasörler (XXL / 2x2 / 3x3)** | ❌ Sınırlı | ✅ **Tam Destek** |
| **CN Simgeleri ve Varsayılan Tema** | Beyaz kenarlıklar | 🎨 **Temiz Resmi CN Simgeleri (Kenarlıksız)** |
| **Hareketle Gezinme ve Son Uygulamalar Katmanı** | Stok | ✅ **Otomatik yapılandırılır (`ro.miui.product.home`)** |
| **Root Yöneticisi Desteği** | — | 🛡️ **Magisk, KernelSU, KSU-Next ve APatch** |
| **Tek Dokunuşla Modül Güncellemeleri** | — | 🔄 **Dahili `updateJson` Otomatik Güncelleme** |
| **Kurulum Dili** | — | 🌍 **Sistem Dilini Otomatik Algılar (20 Dil)** |

---

## 📦 Sürümleme: HyperOS 3 ve HyperOS 4

HyperOS 3 ve HyperOS 4 tamamen farklı başlatıcı mimarileri kullanır; bu nedenle **POCOCNLauncher**, resmi başlatıcı APK'sının tam sürüm numarasını kullanan iki ayrı yayın dalı sürdürür:

| Dal | Sürüm Formatı | Güncel Sürüm | Mimari | Hedef Sistem |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (sistem çalışma zamanı) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Son kararlı HOS3 derlemesi) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Akıllı Dal Otomatik Güncellemeleri:**
> * **`HOS4_*`** kurulumu `update.json` dosyasını yapılandırır — KernelSU / Magisk / APatch içinde **Güncelle**'ye basmak yalnızca daha yeni **HyperOS 4** sürümlerini indirir.
> * **`HOS3_*`** kurulumu `update-hos3.json` dosyasını yapılandırır — **Güncelle**'ye basmak sizi güvenle **HyperOS 3** dalında tutar!

---

## 📥 İndirme ve Kurulum

### 1. ROM'unuz için doğru ZIP dosyasını indirin
👉 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) sayfasına gidin ve indirin:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — **HyperOS 4** için
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — **HyperOS 3** için

### 2. Root Yöneticinizde Flaşlayın
* **Magisk / APatch:** Yöneticiyi açın → **Modüller** → **Depolamadan yükle** → ZIP dosyasını seçin → **Yeniden başlat**.
* **KernelSU / KernelSU-Next:**
  1. *(KSU-Next için önerilir)* `/product/priv-app` dizininin düzgün bağlanması için **Hybrid-Mount** (veya OverlayFS) gibi bir metamodülün kurulu olduğundan emin olun.
  2. KernelSU'yu açın → **Modüller** → **Yükle** → ZIP dosyasını seçin → **Yeniden başlat**.
  3. İlk açılışta modül, `com.miui.home` paketini otomatik olarak varsayılan `HOME` rolü olarak ayarlar ve KSU'da `com.miui.home` için `umount_modules=false` yapılandırmasını yapar!

> ⚠️ **Güncelleme yaparken Hybrid-Mount kullanıcıları için not:** Modülü güncelledikten sonra yeniden başlatmadan önce `sync; sync` komutunu çalıştırın (veya iki kez yeniden başlatın); böylece F2FS tüm bağlı APK dosyalarını temiz bir şekilde diske yazar.

### 3. Nasıl Kaldırılır / POCO Launcher Geri Yüklenir
Geri dönmek ister misiniz? Magisk / KernelSU / APatch içinde `POCO CN Launcher` modülünü **devre dışı bırakın veya kaldırın** ve **yeniden başlatın**. Orijinal POCO Launcher'ınız hiçbir kalıntı bırakmadan hemen geri yüklenecektir.

---

<a id="multilingual-installer"></a>
## 🌍 Çok Dilli Kurulum

Kurulum sırasında `customize.sh`, telefonunuzun sistem yerel ayarını (`persist.sys.locale` / `ro.product.locale`) otomatik olarak algılar ve tüm durum mesajlarını, uyarıları ve talimatları kendi ana dilinizde (**20 dil**, İngilizce yedekli) yazdırır:
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Projeyi Destekleyin

Her sürümün arkasında onlarca saatlik çalışma var: resmi CN HyperOS 4/3 yazılımını ayıklamak, Rust/Flutter çalışma zamanını uyarlamak, Magisk/KernelSU/APatch uyumluluğunu test etmek ve 20 dili sürdürmek — **%100 ücretsiz ve sıfır reklamla**.

> 💭 *Küçük bir katkı bile yalnızca bir transfer değildir — akıcı amiral gemisi animasyonlarının her gün ekranınıza keyif kattığının bir işareti ve yeni HyperOS güncellemelerini daha hızlı yayınlamak için en büyük motivasyondur.*

* 💳 **Uluslararası Kart (Mastercard):** `5324 1030 0026 8490` *(Rusya dışı)*
* 💳 **Rus Kartı (МИР):** `2204 3206 8152 8073` *(Rusya)*
* 📱 **Modül İçinden:** Modül kartındaki **WebUI** düğmesine (Güncelle'den önce) dokunarak **açık tema tanılama penceresini** açın (Hybrid-Mount, `com.miui.home`, HOME rolü, `umount_modules`, Rust runtime ve Theme DRM koruması); destek sayfası için karttaki **`$`** düğmesine (veya WebUI içindeki `DONATE.md` bağlantısına) dokunun.
* 📄 **Tam Ayrıntılar:** [DONATE.md](../DONATE.md) (ödeme yöntemleri [`donate.json`](../donate.json) üzerinden senkronize edilir).

---

## ❓ Sıkça Sorulan Sorular (SSS)

<details>
<summary><b>POCO F9 / F8 / F7 / F6 / X8 Pro / M8 cihazlarında çalışır mı?</b></summary>

Evet! Global, EEA, RU, ID, TR veya TW HyperOS 3 / HyperOS 4 ROM'larına sahip POCO cihazlar için tasarlanmıştır. `MiLauncherGlobal`'i systemless olarak gizler ve `HyperOSLauncher`'ı (`com.miui.home`) uygun `privapp-permissions` ve Son Uygulamalar katmanıyla enjekte eder.
</details>

<details>
<summary><b>HyperOS 4 (~157 MB) neden HyperOS 3'ten (~97 MB) daha büyük?</b></summary>

HyperOS 4 ile Xiaomi, başlatıcının bir bölümünü **Rust/Flutter** motoruna taşıdı. `HyperOSLauncher.apk`, AOT derlenmiş yerel kütüphaneleri (`libapp.so` + `libapp_launcher.so`, ~61 MB) ve HyperOS 4 CN tema/simge kaynaklarını içerir; ROM'daki yerleşik `hyperos.rustruntime.v5` kullanılır.
</details>

<details>
<summary><b>KernelSU / Magisk içindeki "Güncelle" düğmesi çalışıyor mu?</b></summary>

Evet! Her sürüm, doğrudan `update.json` (HOS4) veya `update-hos3.json` (HOS3) dosyasına işaret eden `updateJson` içerir. Yeni bir başlatıcı sürümü yayınlandığında root yöneticinizin içinden **Güncelle**'ye dokunmanız yeterlidir.
</details>

<details>
<summary><b>Uzun süre boşta kaldıktan sonra kilit açarken neden masaüstü yükleme simgesi görünüyordu?</b></summary>

Bu **normal** değildir. HyperOS 4'te (`com.miui.home` `8.01.*` Rust/Flutter), eski CN simge betiklerinden kalan `/data/system/theme/miui_mod_icons` dosyaları her ~8 saatte bir `ThemeReceiver-drm` kontrolünü (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`) tetikleyerek Flutter motorunu kilit açılışında yeniden başlatır. **POCOCNLauncher** artık bunu kurulumda, her açılışta ve **Action** / **WebUI** ile otomatik temizler.
</details>

---

<details>
<summary>🔍 <b>Anahtar Kelimeler ve Etiketler (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>