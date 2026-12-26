<div align="center">

# 🚀 POCOCNLauncher — Lanceur officiel HyperOS CN pour POCO

**Remplacez le POCO Launcher Global allégé par le lanceur système chinois HyperOS (`com.miui.home`), fluide et complet, sur HyperOS 3 et HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Lire dans votre langue (20 langues) :**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · **Français** · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Lanceur chinois Xiaomi sur HyperOS Global" width="640" />

</div>

---

## ✨ Pourquoi avez-vous besoin de POCOCNLauncher ?

Si vous utilisez un smartphone **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, série M8, etc.) sous ROM HyperOS Global, EEA ou RU, vous savez que le **POCO Launcher** (`com.mi.android.globallauncher`) est fortement limité par rapport au lanceur système phare de Xiaomi, **HyperOS System Launcher** (`com.miui.home`) :

* 🐌 **Absence des animations phares** — aucune physique fluide d'ouverture/fermeture d'applications, pas de transitions floues/verre et beaucoup moins d'options de personnalisation.
* 📁 **Dossiers et mise en page limités** — pas de dossiers XXL agrandis, pas de réglage avancé de la taille des icônes ni d'aperçu des applications récentes empilé (style iOS).
* 🎨 **Bordures d'icônes globales** — de vilains cadres blancs ou colorés autour des icônes tierces au lieu des icônes chinoises épurées d'HyperOS.
* ⚠️ **L'installation manuelle d'APK échoue** — installer `MiuiHome.apk` manuellement provoque l'erreur `INSTALL_FAILED_CONFLICTING_PROVIDER`, des permissions `priv-app` manquantes ou casse la navigation par gestes (Récents).

**POCOCNLauncher** résout tout cela en **un clic** sous la forme d'un module root systemless propre — **sans flasher de ROM et 100 % réversible !**

---

## 🔥 Fonctionnalités clés

| Fonctionnalité | POCO Launcher d'origine | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Physique d'ouverture et de fermeture** | Basique | ✨ **Animations fluides phares d'HyperOS** |
| **Récents / Gestionnaire de tâches** | Vertical / Basique | 📱 **Empilé (style iOS), Horizontal et Grille** |
| **Super dossiers (XXL / 2x2 / 3x3)** | ❌ Limité | ✅ **Prise en charge complète** |
| **Icônes CN et thème par défaut** | Bordures blanches | 🎨 **Icônes CN officielles épurées (sans bordures)** |
| **Navigation par gestes et overlay Récents** | D'origine | ✅ **Configuré automatiquement (`ro.miui.product.home`)** |
| **Compatibilité gestionnaires Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next et APatch** |
| **Mises à jour du module en un toucher** | — | 🔄 **Mise à jour auto intégrée via `updateJson`** |
| **Langue de l'installateur** | — | 🌍 **Détection auto de la langue système (20 langues)** |

---

## 📦 Gestion des versions : HyperOS 3 vs HyperOS 4

HyperOS 3 et HyperOS 4 utilisent des architectures de lanceur totalement différentes ; **POCOCNLauncher** maintient donc deux branches de publication dédiées utilisant la version exacte de l'APK officiel du lanceur :

| Branche | Format de version | Version actuelle | Architecture | Système cible |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<version_lanceur>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (runtime système) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<version_lanceur>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (version stable finale HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Mises à jour automatiques intelligentes par branche :**
> * L'installation de **`HOS4_*`** configure `update.json` — appuyer sur **Mettre à jour** dans KernelSU / Magisk / APatch récupérera uniquement les nouvelles versions **HyperOS 4**.
> * L'installation de **`HOS3_*`** configure `update-hos3.json` — appuyer sur **Mettre à jour** vous garde en toute sécurité sur la branche **HyperOS 3** !

---

## 📥 Téléchargement et installation

### 1. Téléchargez le bon fichier ZIP pour votre ROM
👉 Rendez-vous sur [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) et téléchargez :
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — pour **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — pour **HyperOS 3**

### 2. Flashez le module dans votre gestionnaire Root
* **Magisk / APatch :** Ouvrez le gestionnaire → **Modules** → **Installer depuis le stockage** → sélectionnez le ZIP → **Redémarrer**.
* **KernelSU / KernelSU-Next :**
  1. *(Recommandé pour KSU-Next)* Assurez-vous qu'un métamodule tel que **Hybrid-Mount** (ou OverlayFS) est installé afin que `/product/priv-app` soit monté correctement.
  2. Ouvrez KernelSU → **Modules** → **Installer** → sélectionnez le ZIP → **Redémarrer**.
  3. Au premier démarrage, le module définit automatiquement `com.miui.home` comme rôle `HOME` par défaut et configure `umount_modules=false` pour `com.miui.home` dans KSU !

> ⚠️ **Note pour les utilisateurs de Hybrid-Mount lors d'une mise à jour :** Après avoir mis à jour le module, exécutez `sync; sync` avant de redémarrer (ou redémarrez deux fois) pour vous assurer que F2FS vide proprement tous les fichiers APK montés sur le disque.

### 3. Comment désinstaller / restaurer POCO Launcher
Envie de revenir en arrière ? Il suffit de **désactiver ou supprimer** `POCO CN Launcher` dans Magisk / KernelSU / APatch et de **redémarrer**. Votre POCO Launcher d'origine sera immédiatement restauré sans aucune trace résiduelle.

---

<a id="multilingual-installer"></a>
## 🌍 Installateur multilingue

Lors de l'installation, `customize.sh` détecte automatiquement la langue système de votre téléphone (`persist.sys.locale` / `ro.product.locale`) et affiche tous les messages d'état, avertissements et instructions dans votre langue maternelle (**20 langues**, avec l'anglais par défaut) :
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Soutenir le projet

Derrière chaque version se cachent des dizaines d'heures de travail : extraction des firmwares officiels CN HyperOS 4/3, adaptation du runtime Rust/Flutter, tests de compatibilité Magisk/KernelSU/APatch et maintenance de 20 langues — **100 % gratuit et sans aucune publicité**.

> 💭 *Même une petite contribution n'est pas qu'un simple virement : c'est le signe que des animations phares fluides embellissent votre écran chaque jour, et la meilleure motivation pour publier plus vite les nouvelles mises à jour HyperOS.*

* 💳 **Carte internationale (Mastercard) :** `5324 1030 0026 8490` *(hors Russie)*
* 💳 **Carte russe (МИР) :** `2204 3206 8152 8073` *(Russie)*
* 📱 **Dans le module :** Appuyez sur **WebUI** sur la carte du module (avant Mettre à jour) pour ouvrir le **diagnostic clair** (Hybrid-Mount, `com.miui.home`, rôle HOME, `umount_modules`, runtime Rust et protection Theme DRM), et sur **`$`** sur la carte (ou `DONATE.md` dans WebUI) pour la page de soutien.
* 📄 **Tous les détails :** [DONATE.md](../DONATE.md) (les moyens de paiement sont synchronisés via [`donate.json`](../donate.json)).

---

## ❓ FAQ (Foire aux questions)

<details>
<summary><b>Cela fonctionnera-t-il sur POCO F9 / F8 / F7 / F6 / X8 Pro / M8 ?</b></summary>

Oui ! Le module est conçu pour les appareils POCO sous ROM HyperOS 3 / HyperOS 4 Global, EEA, RU, ID, TR ou TW. Il masque `MiLauncherGlobal` de manière systemless et injecte `HyperOSLauncher` (`com.miui.home`) avec les bonnes `privapp-permissions` et l'overlay des Récents.
</details>

<details>
<summary><b>Pourquoi la version HyperOS 4 est-elle plus volumineuse (~157 Mo) que HyperOS 3 (~97 Mo) ?</b></summary>

À partir d'HyperOS 4, Xiaomi a migré une partie du lanceur vers **Rust/Flutter**. `HyperOSLauncher.apk` inclut les bibliothèques natives AOT (`libapp.so` + `libapp_launcher.so`, ~61 Mo) et les ressources du thème/icônes CN HyperOS 4, tout en utilisant le `hyperos.rustruntime.v5` intégré à la ROM.
</details>

<details>
<summary><b>Le bouton « Mettre à jour » dans KernelSU / Magisk fonctionne-t-il ?</b></summary>

Oui ! Chaque version inclut `updateJson` pointant directement vers `update.json` (HOS4) ou `update-hos3.json` (HOS3). Appuyez simplement sur **Mettre à jour** dans votre gestionnaire root dès qu'une nouvelle version du lanceur est publiée.
</details>

<details>
<summary><b>Pourquoi un spinner de chargement apparaissait-il au déverrouillage après plusieurs heures ?</b></summary>

Ce n'est **pas** un comportement normal. Sur HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), d'anciens fichiers non signés dans `/data/system/theme/miui_mod_icons` déclenchent `ThemeReceiver-drm` toutes les ~8 heures (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), forçant le rechargement du moteur Flutter au déverrouillage. **POCOCNLauncher** nettoie et protège désormais cela automatiquement à l'installation, à chaque démarrage et via **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Mots-clés et tags (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
