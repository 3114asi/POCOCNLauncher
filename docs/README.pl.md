<div align="center">

# 🚀 POCOCNLauncher — Oficjalny CN Launcher HyperOS dla POCO

**Zastąp okrojony globalny POCO Launcher płynnym i bogatym w funkcje chińskim systemowym launcherem HyperOS (`com.miui.home`) w systemach HyperOS 3 i HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Czytaj w swoim języku (20 języków):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · **Polski** · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Chiński launcher Xiaomi na globalnym HyperOS" width="640" />

</div>

---

## ✨ Dlaczego potrzebujesz POCOCNLauncher?

Jeśli używasz smartfona **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, seria M8 itd.) z globalnym, europejskim (EEA) lub rosyjskim (RU) ROM-em HyperOS, wiesz, że **POCO Launcher** (`com.mi.android.globallauncher`) jest mocno ograniczony w porównaniu z flagowym **HyperOS System Launcher** (`com.miui.home`) od Xiaomi:

* 🐌 **Brak flagowych animacji** — brak płynnej fizyki otwierania i zamykania aplikacji, brak efektów rozmycia/szkła oraz znacznie mniej opcji personalizacji.
* 📁 **Ograniczone foldery i układ** — brak powiększonych folderów XXL, zaawansowanego skalowania ikon oraz widoku ostatnich aplikacji w stosie (w stylu iOS).
* 🎨 **Globalne ramki ikon** — brzydkie białe lub kolorowe obramowania wokół ikon firm trzecich zamiast czystych chińskich ikon HyperOS.
* ⚠️ **Ręczna instalacja APK kończy się błędem** — ręczna instalacja `MiuiHome.apk` wywołuje błąd `INSTALL_FAILED_CONFLICTING_PROVIDER`, brak uprawnień `priv-app` lub psuje nawigację gestami (Ostatnie aplikacje).

**POCOCNLauncher** rozwiązuje to wszystko **jednym kliknięciem** jako czysty moduł root systemless — **bez wgrywania nowego ROM-u i ze 100% odwracalnością!**

---

## 🔥 Kluczowe funkcje

| Funkcja | Fabryczny POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Fizyka otwierania i zamykania aplikacji** | Podstawowa | ✨ **Flagowe płynne animacje HyperOS** |
| **Ostatnie aplikacje / Menedżer zadań** | Pionowy / Podstawowy | 📱 **Stos (w stylu iOS), Poziomy i Siatka** |
| **Superfoldery (XXL / 2x2 / 3x3)** | ❌ Ograniczone | ✅ **Pełne wsparcie** |
| **Chińskie ikony (CN) i domyślny motyw** | Białe ramki | 🎨 **Czyste oficjalne ikony CN (bez ramek)** |
| **Nawigacja gestami i nakładka Ostatnich** | Fabryczna | ✅ **Automatyczna konfiguracja (`ro.miui.product.home`)** |
| **Obsługa menedżerów Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next i APatch** |
| **Aktualizacje modułu jednym dotknięciem** | — | 🔄 **Wbudowana autoaktualizacja `updateJson`** |
| **Język instalatora** | — | 🌍 **Automatyczne wykrywanie języka systemu (20 języków)** |

---

## 📦 Wersjonowanie: HyperOS 3 vs HyperOS 4

HyperOS 3 i HyperOS 4 korzystają z zupełnie innych architektur launchera, dlatego **POCOCNLauncher** utrzymuje dwie dedykowane gałęzie wydań z dokładnym numerem wersji oficjalnego pliku APK launchera:

| Gałąź | Format wersji | Obecne wydanie | Architektura | System docelowy |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<wersja_launchera>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (runtime systemowy) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<wersja_launchera>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (finalna stabilna kompilacja HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Inteligentne automatyczne aktualizacje gałęzi:**
> * Instalacja **`HOS4_*`** konfiguruje `update.json` — naciśnięcie **Aktualizuj** w KernelSU / Magisk / APatch pobierze wyłącznie nowsze wydania **HyperOS 4**.
> * Instalacja **`HOS3_*`** konfiguruje `update-hos3.json` — naciśnięcie **Aktualizuj** bezpiecznie utrzyma Cię na gałęzi **HyperOS 3**!

---

## 📥 Pobieranie i instalacja

### 1. Pobierz odpowiedni plik ZIP dla swojego ROM-u
👉 Przejdź do [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) i pobierz:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — dla **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — dla **HyperOS 3**

### 2. Wgraj moduł w swoim menedżerze Root
* **Magisk / APatch:** Otwórz menedżer → **Moduły** → **Zainstaluj z pamięci** → wybierz ZIP → **Uruchom ponownie**.
* **KernelSU / KernelSU-Next:**
  1. *(Zalecane dla KSU-Next)* Upewnij się, że masz zainstalowany metamoduł taki jak **Hybrid-Mount** (lub OverlayFS), aby katalog `/product/priv-app` montował się prawidłowo.
  2. Otwórz KernelSU → **Moduły** → **Zainstaluj** → wybierz ZIP → **Uruchom ponownie**.
  3. Przy pierwszym uruchomieniu moduł automatycznie ustawi `com.miui.home` jako domyślną rolę `HOME` oraz skonfiguruje `umount_modules=false` dla `com.miui.home` w KSU!

> ⚠️ **Uwaga dla użytkowników Hybrid-Mount podczas aktualizacji:** Po zaktualizowaniu modułu wykonaj polecenie `sync; sync` przed restartem (lub uruchom urządzenie ponownie dwa razy), aby system plików F2FS poprawnie zapisał wszystkie zamontowane pliki APK.

### 3. Jak odinstalować / przywrócić POCO Launcher
Chcesz wrócić? Po prostu **wyłącz lub usuń** `POCO CN Launcher` w Magisk / KernelSU / APatch i **uruchom ponownie** telefon. Oryginalny POCO Launcher zostanie przywrócony natychmiast, bez żadnych pozostałych zmian.

---

<a id="multilingual-installer"></a>
## 🌍 Wielojęzyczny instalator

Podczas instalacji skrypt `customize.sh` automatycznie wykrywa ustawienia regionalne telefonu (`persist.sys.locale` / `ro.product.locale`) i wyświetla wszystkie komunikaty statusu, ostrzeżenia oraz instrukcje w Twoim ojczystym języku (**20 języków**, z językiem angielskim jako zapasowym):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Wesprzyj projekt

Za każdym wydaniem stoją dziesiątki godzin pracy: wyodrębnianie oficjalnego oprogramowania CN HyperOS 4/3, dostosowywanie środowiska wykonawczego Rust/Flutter, testowanie kompatybilności z Magisk/KernelSU/APatch oraz utrzymanie 20 języków — **w 100% za darmo i bez żadnych reklam**.

> 💭 *Nawet niewielki wkład to nie tylko przelew — to sygnał, że płynne flagowe animacje każdego dnia cieszą Twój ekran, oraz najlepsza motywacja do szybszego wydawania nowych aktualizacji HyperOS.*

* 💳 **Karta międzynarodowa (Mastercard):** `5324 1030 0026 8490` *(poza Rosją)*
* 💳 **Karta rosyjska (МИР):** `2204 3206 8152 8073` *(Rosja)*
* 📱 **Wewnątrz modułu:** Stuknij **WebUI** na karcie modułu (przed Aktualizuj), aby otworzyć **jasne okno diagnostyczne** (Hybrid-Mount, `com.miui.home`, rola HOME, `umount_modules`, runtime Rust i ochrona Theme DRM), a przycisk **`$`** na karcie (lub `DONATE.md` w WebUI) otwiera stronę wsparcia.
* 📄 **Pełne szczegóły:** [DONATE.md](../DONATE.md) (metody płatności są synchronizowane przez [`donate.json`](../donate.json)).

---

## ❓ FAQ (Najczęściej zadawane pytania)

<details>
<summary><b>Czy to zadziała na POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Tak! Moduł został zaprojektowany dla urządzeń POCO z ROM-ami Global, EEA, RU, ID, TR lub TW HyperOS 3 / HyperOS 4. Ukrywa on bezsystemowo (`systemless`) aplikację `MiLauncherGlobal` i wstrzykuje `HyperOSLauncher` (`com.miui.home`) z odpowiednimi uprawnieniami `privapp-permissions` oraz nakładką Ostatnich aplikacji.
</details>

<details>
<summary><b>Dlaczego HyperOS 4 (~157 MB) jest większy niż HyperOS 3 (~97 MB)?</b></summary>

Od HyperOS 4 Xiaomi przeniosło część Launchera na silnik **Rust/Flutter**. `HyperOSLauncher.apk` zawiera natywne biblioteki AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) oraz zasoby motywu/ikon CN HyperOS 4, korzystając z wbudowanego w ROM `hyperos.rustruntime.v5`.
</details>

<details>
<summary><b>Czy przycisk „Aktualizuj” w KernelSU / Magisk działa?</b></summary>

Tak! Każde wydanie zawiera `updateJson` wskazujący bezpośrednio na `update.json` (HOS4) lub `update-hos3.json` (HOS3). Wystarczy dotknąć **Aktualizuj** w swoim menedżerze root, gdy pojawi się nowa wersja launchera.
</details>

<details>
<summary><b>Dlaczego po długim uśpieniu przy odblokowaniu pojawiał się spinner ładowania pulpitu?</b></summary>

To **nie** jest normalne zachowanie. W HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter) stare niepodpisane pliki w `/data/system/theme/miui_mod_icons` co ~8 godzin uruchamiają `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), wymuszając przeładowanie silnika Flutter przy odblokowaniu. **POCOCNLauncher** automatycznie czyści ten konflikt podczas instalacji, przy każdym starcie oraz przez **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Słowa kluczowe i tagi (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
