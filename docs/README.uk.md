<div align="center">

# 🚀 POCOCNLauncher — Офіційний CN-лаунчер HyperOS для POCO

**Замініть спрощений глобальний POCO Launcher на плавний і функціональний китайський системний лаунчер HyperOS (`com.miui.home`) у HyperOS 3 та HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Читати вашою мовою (20 мов):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · **Українська** · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Китайський лаунчер Xiaomi на глобальній HyperOS" width="640" />

</div>

---

## ✨ Навіщо потрібен POCOCNLauncher?

Якщо ви користуєтеся смартфоном **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, серія M8 тощо) на прошивках Global, EEA або RU HyperOS, ви знаєте, що **POCO Launcher** (`com.mi.android.globallauncher`) суттєво обмежений порівняно з флагманським системним лаунчером Xiaomi **HyperOS System Launcher** (`com.miui.home`):

* 🐌 **Відсутні флагманські анімації** — немає плавної фізики відкриття й закриття програм, розмиття/скляних переходів, а параметрів персоналізації значно менше.
* 📁 **Обмежені папки та сітка** — немає збільшених папок XXL, розширеного налаштування розміру іконок і стосу «Нещодавніх» у стилі iOS.
* 🎨 **Глобальні рамки іконок** — непривабливі білі чи кольорові рамки навколо сторонніх значків замість чистих китайських іконок HyperOS.
* ⚠️ **Ручне встановлення APK не працює** — під час ручного встановлення `MiuiHome.apk` виникає збій `INSTALL_FAILED_CONFLICTING_PROVIDER`, бракує дозволів `priv-app` або ламається навігація жестами («Нещодавні»).

**POCOCNLauncher** вирішує все це в **один клік** як чистий systemless root-модуль — **без перепрошивання ROM і зі 100% зворотністю!**

---

## 🔥 Ключові можливості

| Функція | Стоковий POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Фізика відкриття та закриття програм** | Базова | ✨ **Флагманські плавні анімації HyperOS** |
| **Нещодавні / Диспетчер завдань** | Вертикальне / Базове | 📱 **Стосом (у стилі iOS), Горизонтальне та Сітка** |
| **Суперпапки (XXL / 2x2 / 3x3)** | ❌ Обмежено | ✅ **Повна підтримка** |
| **CN-іконки та стандартна тема** | Білі рамки | 🎨 **Чисті офіційні CN-іконки (без рамок)** |
| **Навігація жестами та оверлей Нещодавніх** | Стокові | ✅ **Автоналаштування (`ro.miui.product.home`)** |
| **Підтримка Root-менеджерів** | — | 🛡️ **Magisk, KernelSU, KSU-Next і APatch** |
| **Оновлення модуля в один дотик** | — | 🔄 **Вбудоване автооновлення через `updateJson`** |
| **Мова інсталятора** | — | 🌍 **Автовизначення мови системи (20 мов)** |

---

## 📦 Версії: HyperOS 3 та HyperOS 4

HyperOS 3 та HyperOS 4 використовують зовсім різні архітектури лаунчера, тому **POCOCNLauncher** підтримує дві окремі гілки релізів із точною версією офіційного APK лаунчера:

| Гілка | Формат версії | Поточний реліз | Архітектура | Цільова система |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<версія_лаунчера>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (системний рантайм) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<версія_лаунчера>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (фінальна стабільна збірка HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Розумне автооновлення за гілками:**
> * Встановлення **`HOS4_*`** налаштовує `update.json` — натискання **Оновити** в KernelSU / Magisk / APatch завантажуватиме лише новіші релізи **HyperOS 4**.
> * Встановлення **`HOS3_*`** налаштовує `update-hos3.json` — натискання **Оновити** надійно залишає вас на гілці **HyperOS 3**!

---

## 📥 Завантаження та встановлення

### 1. Завантажте потрібний ZIP для вашої прошивки
👉 Перейдіть до [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) і завантажте:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — для **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — для **HyperOS 3**

### 2. Прошийте модуль у вашому Root-менеджері
* **Magisk / APatch:** Відкрийте менеджер → **Модулі** → **Встановити зі сховища** → оберіть ZIP → **Перезавантажити**.
* **KernelSU / KernelSU-Next:**
  1. *(Рекомендовано для KSU-Next)* Переконайтеся, що встановлено метамодуль на кшталт **Hybrid-Mount** (або OverlayFS), щоб `/product/priv-app` монтувався належним чином.
  2. Відкрийте KernelSU → **Модулі** → **Встановити** → оберіть ZIP → **Перезавантажити**.
  3. Під час першого завантаження модуль автоматично призначить `com.miui.home` стандартною роллю `HOME` і налаштує `umount_modules=false` для `com.miui.home` у KSU!

> ⚠️ **Примітка для користувачів Hybrid-Mount під час оновлення:** Після оновлення модуля виконайте `sync; sync` перед перезавантаженням (або перезавантажтеся двічі), щоб F2FS чисто скинув усі змонтовані APK-файли на диск.

### 3. Як видалити модуль / повернути POCO Launcher
Хочете повернутися? Просто **вимкніть або видаліть** `POCO CN Launcher` у Magisk / KernelSU / APatch і **перезавантажте** пристрій. Оригінальний POCO Launcher відновиться миттєво без жодних залишкових змін.

---

<a id="multilingual-installer"></a>
## 🌍 Багатомовний інсталятор

Під час встановлення `customize.sh` автоматично визначає системну локаль вашого телефона (`persist.sys.locale` / `ro.product.locale`) і виводить усі повідомлення про статус, попередження та інструкції вашою рідною мовою (**20 мов**, із резервною англійською):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Підтримати проєкт

За кожним релізом стоять десятки годин роботи: витягування офіційних прошивок CN HyperOS 4/3, адаптація середовища виконання Rust/Flutter, тестування сумісності з Magisk/KernelSU/APatch і підтримка 20 мов — **на 100% безкоштовно та без жодної реклами**.

> 💭 *Навіть невеликий внесок — це не просто переказ, а сигнал, що плавні флагманські анімації щодня дарують радість вашому екрану, і найкраща мотивація швидше випускати нові оновлення HyperOS.*

* 💳 **Міжнародна картка (Mastercard):** `5324 1030 0026 8490` *(поза межами Росії)*
* 💳 **Російська картка (МИР):** `2204 3206 8152 8073` *(Росія)*
* 📱 **Усередині модуля:** Натисніть **WebUI** на картці модуля (перед кнопкою оновлення), щоб відкрити **світле вікно діагностики** (перевіряє Hybrid-Mount, `com.miui.home`, роль HOME, `umount_modules`, Rust runtime і захист Theme DRM), а кнопка **`$`** на картці (або `DONATE.md` у WebUI) відкриває сторінку підтримки.
* 📄 **Повна інформація:** [DONATE.md](../DONATE.md) (способи оплати синхронізуються через [`donate.json`](../donate.json)).

---

## ❓ Часті запитання (FAQ)

<details>
<summary><b>Чи працюватиме це на POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Так! Модуль розроблено для пристроїв POCO на прошивках Global, EEA, RU, ID, TR або TW HyperOS 3 / HyperOS 4. Він системно (systemless) приховує `MiLauncherGlobal` і впроваджує `HyperOSLauncher` (`com.miui.home`) із правильними `privapp-permissions` та оверлеєм «Нещодавніх».
</details>

<details>
<summary><b>Чому HyperOS 4 більший (~157 МБ), ніж HyperOS 3 (~97 МБ)?</b></summary>

Починаючи з HyperOS 4, Xiaomi перенесла частину лаунчера на рушій **Rust/Flutter**. `HyperOSLauncher.apk` містить AOT-скомпільовані нативні бібліотеки (`libapp.so` + `libapp_launcher.so`, ~61 МБ) та ресурси китайської теми/іконок HyperOS 4, використовуючи вбудований у ROM `hyperos.rustruntime.v5`.
</details>

<details>
<summary><b>Чи працює кнопка «Оновити» в KernelSU / Magisk?</b></summary>

Так! Кожен реліз містить `updateJson`, що вказує безпосередньо на `update.json` (HOS4) або `update-hos3.json` (HOS3). Просто натисніть **Оновити** у вашому root-менеджері щоразу, коли виходить нова версія лаунчера.
</details>

<details>
<summary><b>Чому під час розблокування після тривалого простою іноді з'являвся спінер завантаження?</b></summary>

Це **не** нормальна поведінка HyperOS. На HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter) застарілі непідписані файли в `/data/system/theme/miui_mod_icons` кожні ~8 годин викликають `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), змушуючи рушій Flutter перезапускатися при розблокуванні. **POCOCNLauncher** тепер автоматично очищає їх під час встановлення, при кожному завантаженні та через **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Ключові слова та теги (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
