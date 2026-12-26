<div align="center">

# 🚀 POCOCNLauncher — Официальный CN-лаунчер HyperOS для POCO

**Замените урезанный глобальный POCO Launcher на плавный и функциональный китайский системный лаунчер HyperOS (`com.miui.home`) в HyperOS 3 и HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Читать на вашем языке (20 языков):**
[English](../README.md) · **Русский** · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Китайский лаунчер Xiaomi на глобальной HyperOS" width="640" />

</div>

---

## ✨ Зачем нужен POCOCNLauncher?

Если вы пользуетесь смартфоном **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, серия M8 и др.) на прошивках Global, EEA или RU HyperOS, вы наверняка знаете, что **POCO Launcher** (`com.mi.android.globallauncher`) сильно урезан по сравнению с флагманским системным лаунчером Xiaomi **HyperOS System Launcher** (`com.miui.home`):

* 🐌 **Нет флагманских анимаций** — отсутствует плавная физика открытия и закрытия приложений, размытие/стеклянные переходы, а настроек персонализации гораздо меньше.
* 📁 **Ограниченные папки и сетка** — нет увеличенных папок XXL, расширенной настройки размера иконок и стопки «Недавних» в стиле iOS.
* 🎨 **Глобальные рамки иконок** — некрасивые белые или цветные рамки вокруг сторонних значков вместо чистых китайских иконок HyperOS.
* ⚠️ **Ручная установка APK не работает** — при обычной установке `MiuiHome.apk` возникают ошибки `INSTALL_FAILED_CONFLICTING_PROVIDER`, нехватка прав `priv-app` или перестают работать жесты навигации («Недавние»).

**POCOCNLauncher** решает всё это в **один клик** как аккуратный systemless root-модуль — **без перепрошивки ROM и со 100% обратимостью!**

---

## 🔥 Ключевые возможности

| Функция | Стоковый POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Физика открытия и закрытия приложений** | Базовая | ✨ **Флагманские плавные анимации HyperOS** |
| **Меню «Недавние» / Диспетчер задач** | Вертикальное / Базовое | 📱 **Стопка (в стиле iOS), Горизонтальное и Сетка** |
| **Суперпапки (XXL / 2x2 / 3x3)** | ❌ Ограничено | ✅ **Полная поддержка** |
| **CN-иконки и тема по умолчанию** | Белые рамки | 🎨 **Чистые официальные CN-иконки (без рамок)** |
| **Навигация жестами и оверлей «Недавних»** | Стоковые | ✅ **Автонастройка (`ro.miui.product.home`)** |
| **Поддержка Root-менеджеров** | — | 🛡️ **Magisk, KernelSU, KSU-Next и APatch** |
| **Обновление модуля в одно касание** | — | 🔄 **Встроенное автообновление через `updateJson`** |
| **Язык установщика** | — | 🌍 **Автоопределение языка системы (20 языков)** |

---

## 📦 Версии: HyperOS 3 и HyperOS 4

HyperOS 3 и HyperOS 4 используют совершенно разные архитектуры лаунчера, поэтому **POCOCNLauncher** поддерживает две отдельные ветки релизов с точной нумерацией официального APK лаунчера:

| Ветка | Формат версии | Текущий релиз | Архитектура | Целевая система |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<версия_лаунчера>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (системный рантайм) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<версия_лаунчера>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (финальная стабильная сборка HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Умное автообновление по веткам:**
> * Установка **`HOS4_*`** настраивает `update.json` — нажатие **Обновить** в KernelSU / Magisk / APatch будет загружать только новые релизы **HyperOS 4**.
> * Установка **`HOS3_*`** настраивает `update-hos3.json` — нажатие **Обновить** надёжно оставит вас на ветке **HyperOS 3**!

---

## 📥 Скачивание и установка

### 1. Скачайте подходящий ZIP-архив для вашей прошивки
👉 Перейдите в [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) и скачайте:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — для **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — для **HyperOS 3**

### 2. Прошейте модуль в вашем Root-менеджере
* **Magisk / APatch:** Откройте менеджер → **Модули** → **Установить из хранилища** → выберите ZIP → **Перезагрузить**.
* **KernelSU / KernelSU-Next:**
  1. *(Рекомендуется для KSU-Next)* Убедитесь, что установлен метамодуль вроде **Hybrid-Mount** (или OverlayFS), чтобы каталог `/product/priv-app` монтировался корректно.
  2. Откройте KernelSU → **Модули** → **Установить** → выберите ZIP → **Перезагрузить**.
  3. При первой загрузке модуль автоматически назначит `com.miui.home` ролью `HOME` по умолчанию и настроит `umount_modules=false` для `com.miui.home` в KSU!

> ⚠️ **Примечание для пользователей Hybrid-Mount при обновлении:** После обновления модуля выполните команду `sync; sync` перед перезагрузкой (или перезагрузите устройство дважды), чтобы F2FS гарантированно сбросил все смонтированные APK-файлы на диск.

### 3. Как удалить модуль / вернуть POCO Launcher
Хотите вернуться обратно? Просто **отключите или удалите** `POCO CN Launcher` в Magisk / KernelSU / APatch и **перезагрузите** смартфон. Оригинальный POCO Launcher восстановится сразу и без каких-либо следов.

---

<a id="multilingual-installer"></a>
## 🌍 Мультиязычный установщик

Во время установки `customize.sh` автоматически определяет системную локаль вашего телефона (`persist.sys.locale` / `ro.product.locale`) и выводит все статусы, предупреждения и инструкции на вашем родном языке (**20 языков**, с резервным английским):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Поддержать проект

За каждым релизом стоят десятки часов работы: извлечение официальных прошивок CN HyperOS 4/3, адаптация среды выполнения Rust/Flutter, тестирование совместимости с Magisk/KernelSU/APatch и поддержка 20 языков — **на 100% бесплатно и без рекламы**.

> 💭 *Даже небольшой вклад — это не просто перевод, а знак того, что плавные флагманские анимации каждый день радуют ваш глаз, и лучшая мотивация выпускать свежие обновления HyperOS ещё быстрее.*

* 💳 **Международная карта (Mastercard):** `5324 1030 0026 8490` *(за пределами России)*
* 💳 **Российская карта (МИР):** `2204 3206 8152 8073` *(Россия)*
* 📱 **Внутри модуля:** Нажмите кнопку **WebUI** на карточке модуля (сразу перед кнопкой обновления), чтобы открыть **светлое окно диагностики** (проверяет Hybrid-Mount, `com.miui.home`, роль HOME, `umount_modules`, Rust runtime и защиту Theme DRM), а кнопка **`$`** на карточке модуля (или ссылка `DONATE.md` в WebUI) открывает отдельную страницу поддержки!
* 📄 **Подробности:** [DONATE.md](../DONATE.md) (способы оплаты синхронизируются через [`donate.json`](../donate.json)).

---

## ❓ Часто задаваемые вопросы (FAQ)

<details>
<summary><b>Будет ли это работать на POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Да! Модуль разработан для устройств POCO на прошивках Global, EEA, RU, ID, TR или TW HyperOS 3 / HyperOS 4. Он системно (systemless) скрывает `MiLauncherGlobal` и внедряет `HyperOSLauncher` (`com.miui.home`) с корректными `privapp-permissions` и оверлеем «Недавних».
</details>

<details>
<summary><b>Почему версия для HyperOS 4 больше (~157 МБ), чем для HyperOS 3 (~97 МБ)?</b></summary>

Начиная с HyperOS 4, Xiaomi перенесла часть системного лаунчера на движок **Rust/Flutter**. `HyperOSLauncher.apk` содержит AOT-скомпилированные нативные библиотеки (`libapp.so` + `libapp_launcher.so`, ~61 МБ) и ресурсы китайской темы/иконок HyperOS 4, используя при этом встроенный системный `hyperos.rustruntime.v5`.
</details>

<details>
<summary><b>Работает ли кнопка «Обновить» в KernelSU / Magisk?</b></summary>

Да! Каждый релиз содержит `updateJson`, указывающий напрямую на `update.json` (HOS4) или `update-hos3.json` (HOS3). Просто нажмите **Обновить** в вашем root-менеджере, когда выйдет новая версия лаунчера.
</details>

<details>
<summary><b>Почему при разблокировке после долгого простоя иногда появлялся спиннер загрузки рабочего стола?</b></summary>

Этот спиннер — **не** нормальное поведение HyperOS. На HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter) устаревшие неподписанные файлы в `/data/system/theme/miui_mod_icons` (оставшиеся от старых ручных скриптов CN-иконок) раз в ~8 часов вызывают срабатывание `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), что принудительно перезапускает движок Flutter при следующей разблокировке. Теперь **POCOCNLauncher** автоматически очищает их при установке, при каждой загрузке и через **Action** / **WebUI** — при этом официальные CN-иконки продолжают работать из `/product/media/theme/miui_mod_icons/`.
</details>

---

<details>
<summary>🔍 <b>Ключевые слова и теги (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
