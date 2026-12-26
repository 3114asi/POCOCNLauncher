<div align="center">

# 🚀 POCOCNLauncher — Offizieller HyperOS CN Launcher für POCO

**Ersetze den abgespeckten Global POCO Launcher durch den flüssigen, funktionsreichen chinesischen HyperOS System Launcher (`com.miui.home`) unter HyperOS 3 und HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **In deiner Sprache lesen (20 Sprachen):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · **Deutsch** · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Xiaomi CN Launcher auf Global HyperOS" width="640" />

</div>

---

## ✨ Warum brauchst du POCOCNLauncher?

Wenn du ein **POCO**-Smartphone (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, M8-Serie usw.) mit Global-, EEA- oder RU-HyperOS-ROM nutzt, weißt du, dass der **POCO Launcher** (`com.mi.android.globallauncher`) im Vergleich zu Xiaomis Flaggschiff **HyperOS System Launcher** (`com.miui.home`) stark eingeschränkt ist:

* 🐌 **Fehlende Flaggschiff-Animationen** — keine flüssige App-Öffnungs-/Schließphysik, keine Unschärfe-/Glasübergänge und deutlich weniger Anpassungsoptionen.
* 📁 **Eingeschränkte Ordner & Layouts** — keine vergrößerten XXL-Ordner, keine erweiterte Symbolgrößen-Anpassung und keine gestapelte („iOS-Stil“) Anwendungsverlauf-Ansicht (Recents).
* 🎨 **Globale Symbolrahmen** — unschöne weiße oder farbige Rahmen um Drittanbieter-Symbole statt sauberer chinesischer HyperOS-Symbole.
* ⚠️ **Manuelle APK-Installationen schlagen fehl** — das manuelle Installieren von `MiuiHome.apk` stürzt mit `INSTALL_FAILED_CONFLICTING_PROVIDER`, fehlenden `priv-app`-Berechtigungen oder defekter Gestennavigation (Recents) ab.

**POCOCNLauncher** löst all das mit **einem Klick** als sauberes Systemless-Root-Modul — **kein ROM-Flashen nötig und zu 100 % rückgängig zu machen!**

---

## 🔥 Hauptfunktionen

| Funktion | Standard-POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **App-Öffnungs- & Schließphysik** | Einfach | ✨ **Flüssige HyperOS-Flaggschiff-Animationen** |
| **Recents / Task-Manager** | Vertikal / Einfach | 📱 **Gestapelt (iOS-Stil), Horizontal & Raster** |
| **Super-Ordner (XXL / 2x2 / 3x3)** | ❌ Eingeschränkt | ✅ **Volle Unterstützung** |
| **CN-Symbole & Standard-Design** | Weiße Rahmen | 🎨 **Saubere offizielle CN-Symbole (ohne Rahmen)** |
| **Gestennavigation & Recents-Overlay** | Stock | ✅ **Automatisch konfiguriert (`ro.miui.product.home`)** |
| **Root-Manager-Unterstützung** | — | 🛡️ **Magisk, KernelSU, KSU-Next & APatch** |
| **Ein-Tipp-Modul-Updates** | — | 🔄 **Integriertes `updateJson`-Auto-Update** |
| **Installationssprache** | — | 🌍 **Automatische Erkennung der Systemsprache (20 Sprachen)** |

---

## 📦 Versionierung: HyperOS 3 vs. HyperOS 4

HyperOS 3 und HyperOS 4 verwenden völlig unterschiedliche Launcher-Architekturen, daher pflegt **POCOCNLauncher** zwei eigene Release-Zweige mit der exakten Versionsnummer der offiziellen Launcher-APK:

| Zweig | Versionsformat | Aktuelles Release | Architektur | Zielsystem |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (nutzt System-Laufzeit) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (finaler stabiler HOS3-Build) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Intelligente Zweig-Auto-Updates:**
> * Die Installation von **`HOS4_*`** konfiguriert `update.json` — ein Klick auf **Aktualisieren** in KernelSU / Magisk / APatch lädt ausschließlich neuere **HyperOS 4**-Releases herunter.
> * Die Installation von **`HOS3_*`** konfiguriert `update-hos3.json` — ein Klick auf **Aktualisieren** hält dich sicher im **HyperOS 3**-Zweig!

---

## 📥 Download & Installation (Herunterladen & Installieren)

### 1. Lade die passende ZIP-Datei für dein ROM herunter
👉 Gehe zu den [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) und lade herunter:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — für **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — für **HyperOS 3**

### 2. In deinem Root-Manager flashen
* **Magisk / APatch:** Öffne den Manager → **Module** → **Aus Speicher installieren** → ZIP auswählen → **Neu starten**.
* **KernelSU / KernelSU-Next:**
  1. *(Empfohlen für KSU-Next)* Stelle sicher, dass ein Metamodul wie **Hybrid-Mount** (oder OverlayFS) installiert ist, damit `/product/priv-app` korrekt eingehängt wird.
  2. Öffne KernelSU → **Module** → **Installieren** → ZIP auswählen → **Neu starten**.
  3. Beim ersten Start legt das Modul automatisch `com.miui.home` als Standard-`HOME`-Rolle fest und konfiguriert `umount_modules=false` für `com.miui.home` in KSU!

> ⚠️ **Hinweis für Hybrid-Mount-Nutzer bei Updates:** Führe nach dem Aktualisieren des Moduls vor dem Neustart `sync; sync` aus (oder starte zweimal neu), damit F2FS alle eingehängten APK-Dateien sauber auf den Speicher schreibt.

### 3. Deinstallieren / POCO Launcher wiederherstellen
Möchtest du zurück? **Deaktiviere oder entferne** einfach `POCO CN Launcher` in Magisk / KernelSU / APatch und **starte neu**. Dein ursprünglicher POCO Launcher wird sofort und ohne verbleibende Änderungen wiederhergestellt.

---

<a id="multilingual-installer"></a>
## 🌍 Mehrsprachiger Installer

Während der Installation erkennt `customize.sh` automatisch die Systemsprache deines Smartphones (`persist.sys.locale` / `ro.product.locale`) und gibt alle Statusmeldungen, Warnungen und Anweisungen in deiner Muttersprache aus (**20 Sprachen**, mit Englisch als Fallback):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Projekt unterstützen

Hinter jedem Release stecken Dutzende Stunden Arbeit: das Extrahieren offizieller CN-HyperOS-4/3-Firmware, das Anpassen der Rust/Flutter-Laufzeitumgebung, das Testen der Kompatibilität mit Magisk/KernelSU/APatch und die Pflege von 20 Sprachen — **100 % kostenlos und völlig werbefrei**.

> 💭 *Schon ein kleiner Beitrag ist nicht nur eine Überweisung — er ist ein Zeichen dafür, dass flüssige Flaggschiff-Animationen dir jeden Tag Freude auf dem Bildschirm bereiten, und die beste Motivation, neue HyperOS-Updates noch schneller bereitzustellen.*

* 💳 **Internationale Karte (Mastercard):** `5324 1030 0026 8490` *(außerhalb Russlands)*
* 💳 **Russische Karte (МИР):** `2204 3206 8152 8073` *(Russland)*
* 📱 **Im Modul:** Tippe auf der Modulkarte auf **WebUI** (vor der Update-Schaltfläche) für das **helle Diagnosefenster** (prüft Hybrid-Mount, `com.miui.home`, HOME-Rolle, `umount_modules`, Rust-Laufzeit und Theme-DRM-Schutz), und auf **`$`** auf der Modulkarte (oder `DONATE.md` im WebUI) für die Support-Seite.
* 📄 **Alle Details:** [DONATE.md](../DONATE.md) (Zahlungsmethoden werden über [`donate.json`](../donate.json) synchronisiert).

---

## ❓ Häufig gestellte Fragen (FAQ)

<details>
<summary><b>Funktioniert das auf POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Ja! Es wurde für POCO-Geräte mit Global-, EEA-, RU-, ID-, TR- oder TW-HyperOS-3-/HyperOS-4-ROMs entwickelt. Es blendet `MiLauncherGlobal` systemlos aus und bindet `HyperOSLauncher` (`com.miui.home`) mit den richtigen `privapp-permissions` und dem Recents-Overlay ein.
</details>

<details>
<summary><b>Warum ist HyperOS 4 größer (~157 MB) als HyperOS 3 (~97 MB)?</b></summary>

Ab HyperOS 4 nutzt Xiaomi Teile des Launchers mit **Rust/Flutter**. `HyperOSLauncher.apk` enthält AOT-kompilierte native Bibliotheken (`libapp.so` + `libapp_launcher.so`, ~61 MB) sowie CN-Theme-/Icon-Ressourcen und verwendet die integrierte `hyperos.rustruntime.v5` des ROMs.
</details>

<details>
<summary><b>Funktioniert die Schaltfläche „Aktualisieren“ in KernelSU / Magisk?</b></summary>

Ja! Jedes Release enthält eine `updateJson`, die direkt auf `update.json` (HOS4) oder `update-hos3.json` (HOS3) verweist. Tippe einfach in deinem Root-Manager auf **Aktualisieren**, sobald eine neue Launcher-Version erscheint.
</details>

<details>
<summary><b>Warum erschien beim Entsperren nach längerer Ruhezeit manchmal ein Lade-Spinner?</b></summary>

Das ist **kein** normales HyperOS-Verhalten. Unter HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter) lösen alte unsignierte Dateien in `/data/system/theme/miui_mod_icons` alle ~8 Stunden `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`) aus, sodass die Flutter-Engine beim nächsten Entsperren neu lädt. **POCOCNLauncher** bereinigt und schützt dies jetzt automatisch bei Installation, jedem Boot sowie über **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Schlüsselwörter & Tags (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
