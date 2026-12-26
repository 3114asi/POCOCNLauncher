<div align="center">

# 🚀 POCOCNLauncher — Launcher Ufficiale HyperOS CN per POCO

**Sostituisci il limitato POCO Launcher Global con il fluido e completo Launcher di Sistema HyperOS cinese (`com.miui.home`) su HyperOS 3 e HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Leggi nella tua lingua (20 lingue):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · **Italiano** · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Launcher Xiaomi CN su HyperOS Global" width="640" />

</div>

---

## ✨ Perché hai bisogno di POCOCNLauncher?

Se usi uno smartphone **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, serie M8, ecc.) con ROM HyperOS Global, EEA o RU, sai già che **POCO Launcher** (`com.mi.android.globallauncher`) è fortemente limitato rispetto al **Launcher di Sistema HyperOS** top di gamma di Xiaomi (`com.miui.home`):

* 🐌 **Animazioni flagship mancanti** — nessuna fisica fluida di apertura/chiusura delle app, nessuna transizione con sfocatura/vetro e meno opzioni di personalizzazione.
* 📁 **Cartelle e layout limitati** — niente cartelle ingrandite XXL, niente regolazione avanzata delle dimensioni delle icone e niente Recenti impilati (stile iOS).
* 🎨 **Bordi sulle icone Global** — brutte cornici bianche o colorate attorno alle icone di terze parti invece delle icone pulite di HyperOS cinese.
* ⚠️ **L'installazione manuale dell'APK fallisce** — installare `MiuiHome.apk` manualmente va in crash con `INSTALL_FAILED_CONFLICTING_PROVIDER`, permessi `priv-app` mancanti o navigazione a gesti (Recenti) non funzionante.

**POCOCNLauncher** risolve tutto questo con **un clic** come modulo root systemless pulito — **nessun flash di ROM richiesto e reversibile al 100%!**

---

## 🔥 Caratteristiche Principali

| Funzionalità | POCO Launcher Stock | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Fisica di Apertura e Chiusura App** | Base | ✨ **Animazioni Fluide Flagship HyperOS** |
| **Recenti / Gestore Attività** | Verticale / Base | 📱 **Impilato (stile iOS), Orizzontale e Griglia** |
| **Super Cartelle (XXL / 2x2 / 3x3)** | ❌ Limitato | ✅ **Supporto Completo** |
| **Icone CN e Tema Predefinito** | Bordi bianchi | 🎨 **Icone CN Ufficiali Pulite (Senza Bordi)** |
| **Navigazione a Gesti e Overlay Recenti** | Stock | ✅ **Auto-configurato (`ro.miui.product.home`)** |
| **Supporto Gestori Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next e APatch** |
| **Aggiornamenti Modulo in un Tocco** | — | 🔄 **Auto-aggiornamento Integrato con `updateJson`** |
| **Lingua dell'Installer** | — | 🌍 **Rileva Automaticamente la Lingua di Sistema (20 Lingue)** |

---

## 📦 Versionamento: HyperOS 3 vs HyperOS 4

HyperOS 3 e HyperOS 4 utilizzano architetture di launcher completamente diverse, quindi **POCOCNLauncher** mantiene due rami di rilascio dedicati usando la versione esatta dell'APK ufficiale del launcher:

| Ramo | Formato Versione | Versione Attuale | Architettura | Sistema Target |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (runtime di sistema) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Build finale stabile HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Aggiornamenti Automatici Intelligenti per Ramo:**
> * L'installazione di **`HOS4_*`** configura `update.json` — premendo **Aggiorna** in KernelSU / Magisk / APatch verranno scaricate solo le nuove versioni per **HyperOS 4**.
> * L'installazione di **`HOS3_*`** configura `update-hos3.json` — premendo **Aggiorna** resterai al sicuro sul ramo **HyperOS 3**!

---

## 📥 Download e Installazione

### 1. Scarica lo ZIP giusto per la tua ROM
👉 Vai su [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) e scarica:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — per **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — per **HyperOS 3**

### 2. Installa nel tuo Gestore Root
* **Magisk / APatch:** Apri il gestore → **Moduli** → **Installa dalla memoria** → seleziona lo ZIP → **Riavvia**.
* **KernelSU / KernelSU-Next:**
  1. *(Consigliato per KSU-Next)* Assicurati che sia installato un metamodulo come **Hybrid-Mount** (o OverlayFS) affinché `/product/priv-app` venga montato correttamente.
  2. Apri KernelSU → **Moduli** → **Installa** → seleziona lo ZIP → **Riavvia**.
  3. Al primo avvio, il modulo imposta automaticamente `com.miui.home` come ruolo `HOME` predefinito e configura `umount_modules=false` per `com.miui.home` in KSU!

> ⚠️ **Nota per gli utenti Hybrid-Mount durante l'aggiornamento:** Dopo aver aggiornato il modulo, esegui `sync; sync` prima di riavviare (o riavvia due volte) per assicurarti che F2FS svuoti in modo pulito tutti i file APK montati.

### 3. Come Disinstallare / Ripristinare POCO Launcher
Vuoi tornare indietro? Semplicemente **disattiva o rimuovi** `POCO CN Launcher` in Magisk / KernelSU / APatch e **riavvia**. Il tuo POCO Launcher originale verrà ripristinato immediatamente senza alcuna modifica residua.

---

<a id="multilingual-installer"></a>
## 🌍 Installer Multilingue

Durante l'installazione, `customize.sh` rileva automaticamente la lingua di sistema del telefono (`persist.sys.locale` / `ro.product.locale`) e stampa tutti i messaggi di stato, gli avvisi e le istruzioni nella tua lingua madre (**20 lingue**, con l'inglese come fallback):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Sostieni il Progetto

Dietro ogni rilascio ci sono decine di ore di lavoro: estrazione del firmware ufficiale CN HyperOS 4/3, adattamento del runtime Rust/Flutter, test di compatibilità su Magisk/KernelSU/APatch e manutenzione di 20 lingue — **100% gratuito e senza pubblicità**.

> 💭 *Anche un piccolo contributo non è solo un trasferimento — è il segnale che le animazioni fluide da flagship portano gioia sul tuo schermo ogni giorno, e la migliore motivazione per rilasciare i nuovi aggiornamenti HyperOS ancora più velocemente.*

* 💳 **Carta Internazionale (Mastercard):** `5324 1030 0026 8490` *(fuori dalla Russia)*
* 💳 **Carta Russa (МИР):** `2204 3206 8152 8073` *(Russia)*
* 📱 **Dentro il modulo:** Tocca **WebUI** sulla scheda del modulo (prima di Aggiorna) per aprire la **diagnostica chiara** (Hybrid-Mount, `com.miui.home`, ruolo HOME, `umount_modules`, runtime Rust e protezione Theme DRM), e tocca **`$`** sulla scheda (o `DONATE.md` nel WebUI) per la pagina di supporto.
* 📄 **Dettagli Completi:** [DONATE.md](../DONATE.md) (i metodi di pagamento sono sincronizzati tramite [`donate.json`](../donate.json)).

---

## ❓ Domande Frequenti (FAQ)

<details>
<summary><b>Funzionerà su POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Sì! È progettato per dispositivi POCO con ROM HyperOS 3 / HyperOS 4 Global, EEA, RU, ID, TR o TW. Nasconde `MiLauncherGlobal` in modalità systemless e inietta `HyperOSLauncher` (`com.miui.home`) con i corretti `privapp-permissions` e l'overlay Recenti.
</details>

<details>
<summary><b>Perché HyperOS 4 è più grande (~157 MB) di HyperOS 3 (~97 MB)?</b></summary>

Da HyperOS 4 Xiaomi ha migrato parte del Launcher su **Rust/Flutter**. `HyperOSLauncher.apk` include librerie native AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) e risorse tema/icone CN di HyperOS 4, utilizzando `hyperos.rustruntime.v5` integrato nella ROM.
</details>

<details>
<summary><b>Il pulsante "Aggiorna" in KernelSU / Magisk funziona?</b></summary>

Sì! Ogni rilascio include `updateJson` che punta direttamente a `update.json` (HOS4) o `update-hos3.json` (HOS3). Basta toccare **Aggiorna** nel tuo gestore root ogni volta che viene rilasciata una nuova versione del launcher.
</details>

<details>
<summary><b>Perché compariva uno spinner di caricamento allo sblocco dopo ore di inattività?</b></summary>

**Non** è un comportamento normale. Su HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), vecchi file non firmati in `/data/system/theme/miui_mod_icons` attivano ogni ~8 ore `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), forzando il ricaricamento di Flutter allo sblocco. **POCOCNLauncher** ora pulisce e protegge automaticamente all'installazione, ad ogni avvio e tramite **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Parole chiave e Tag (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>