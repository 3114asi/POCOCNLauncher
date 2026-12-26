<div align="center">

# 🚀 POCOCNLauncher — مشغّل HyperOS CN الرسمي لأجهزة POCO

**استبدل مشغّل POCO العالمي المحدود بمشغّل نظام HyperOS الصيني السلس والغني بالميزات (`com.miui.home`) على HyperOS 3 و HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **اقرأ بلغتك (20 لغة):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · **العربية** · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Xiaomi CN Launcher on Global HyperOS" width="640" />

</div>

---

## ✨ لماذا تحتاج إلى POCOCNLauncher؟

إذا كنت تستخدم هاتف **POCO** (مثل POCO F9 / F9 Pro / F9 Ultra، أو F8 / F8 Pro / F8 Ultra، أو F7، أو F6، أو X8 / X8 Pro، أو X7، أو سلسلة M8، إلخ) على رومات HyperOS العالمية أو EEA أو RU، فأنت تعلم أن **POCO Launcher** (`com.mi.android.globallauncher`) محدود للغاية مقارنة بمشغّل **HyperOS System Launcher** (`com.miui.home`) الرائد من شاومي:

* 🐌 **غياب الرسوم المتحركة الرائدة** — لا توجد فيزياء سلسة لفتح/إغلاق التطبيقات، ولا انتقالات ضبابية/زجاجية، وخيارات تخصيص أقل.
* 📁 **مجلدات وتخطيطات محدودة** — لا توجد مجلدات XXL المكبّرة، ولا تحجيم متقدم للأيقونات، ولا قائمة تطبيقات أخيرة (Recents) مكدسة بنمط iOS.
* 🎨 **إطارات الأيقونات العالمية** — إطارات بيضاء/ملونة قبيحة حول أيقونات الطرف الثالث بدلاً من أيقونات HyperOS الصينية النظيفة.
* ⚠️ **فشل التثبيت اليدوي للـ APK** — يؤدي تثبيت `MiuiHome.apk` يدوياً إلى الانهيار مع خطأ `INSTALL_FAILED_CONFLICTING_PROVIDER` أو نقص أذونات `priv-app` أو تعطل التنقل بالإيماءات (Recents).

يحل **POCOCNLauncher** كل هذا **بنقرة واحدة** كوحدة روت نظيفة بدون تعديل النظام (systemless) — **دون الحاجة إلى تفليش روم، وقابل للإزالة بنسبة 100%!**

---

## 🔥 الميزات الرئيسية

| الميزة | مشغّل POCO الأصلي | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **فيزياء فتح وإغلاق التطبيقات** | أساسية | ✨ **رسوم متحركة سلسة رائدة من HyperOS** |
| **التطبيقات الأخيرة / مدير المهام (Recents)** | عمودي / أساسي | 📱 **مكدس (بنمط iOS)، أفقي وشبكي** |
| **المجلدات الفائقة (XXL / 2x2 / 3x3)** | ❌ محدود | ✅ **دعم كامل** |
| **الأيقونات الصينية والسمة الافتراضية** | حواف بيضاء | 🎨 **أيقونات CN رسمية نظيفة (بدون حواف)** |
| **التنقل بالإيماءات وتراكب Recents** | أصلي | ✅ **إعداد تلقائي (`ro.miui.product.home`)** |
| **دعم مدراء الروت** | — | 🛡️ **Magisk و KernelSU و KSU-Next و APatch** |
| **تحديث الوحدة بنقرة واحدة** | — | 🔄 **تحديث تلقائي مدمج عبر `updateJson`** |
| **لغة المثبّت** | — | 🌍 **يكتشف لغة النظام تلقائياً (20 لغة)** |

---

## 📦 نظام الإصدارات: HyperOS 3 مقابل HyperOS 4

يستخدم كل من HyperOS 3 و HyperOS 4 بنية مشغّل مختلفة تماماً، لذلك يحافظ **POCOCNLauncher** على فرعي إصدار مخصصين باستخدام رقم الإصدار الدقيق من ملف APK الرسمي للمشغّل:

| الفرع | صيغة الإصدار | الإصدار الحالي | البنية | النظام المستهدف |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (بيئة النظام) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (آخر بناء مستقر لـ HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **تحديثات تلقائية ذكية حسب الفرع:**
> * تثبيت **`HOS4_*`** يضبط ملف `update.json` — الضغط على **Update** في KernelSU / Magisk / APatch سيجلب فقط إصدارات **HyperOS 4** الأحدث.
> * تثبيت **`HOS3_*`** يضبط ملف `update-hos3.json` — الضغط على **Update** يبقيك بأمان على فرع **HyperOS 3**!

---

## 📥 التنزيل والتثبيت

### 1. نزّل ملف ZIP المناسب لرومك
👉 انتقل إلى [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) ونزّل:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — لنظام **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — لنظام **HyperOS 3**

### 2. قم بالتفليش عبر مدير الروت الخاص بك
* **Magisk / APatch:** افتح المدير ← **Modules** ← **Install from storage** ← اختر ملف ZIP ← **Reboot**.
* **KernelSU / KernelSU-Next:**
  1. *(موصى به لـ KSU-Next)* تأكد من تثبيت وحدة ميتا (metamodule) مثل **Hybrid-Mount** (أو OverlayFS) حتى يتم تحميل `/product/priv-app` بشكل صحيح.
  2. افتح KernelSU ← **Modules** ← **Install** ← اختر ملف ZIP ← **Reboot**.
  3. عند الإقلاع الأول، تقوم الوحدة تلقائياً بتعيين `com.miui.home` كدور `HOME` الافتراضي وضبط `umount_modules=false` لـ `com.miui.home` في KSU!

> ⚠️ **ملاحظة لمستخدمي Hybrid-Mount عند التحديث:** بعد تحديث الوحدة، نفّذ الأمر `sync; sync` قبل إعادة التشغيل (أو أعد التشغيل مرتين) لضمان إفراغ F2FS لجميع ملفات APK المحمّلة بشكل نظيف.

### 3. كيفية إلغاء التثبيت / استعادة مشغّل POCO
هل تريد العودة؟ ببساطة **عطّل أو أزل** `POCO CN Launcher` في Magisk / KernelSU / APatch ثم **أعد التشغيل**. ستتم استعادة مشغّل POCO الأصلي فوراً دون أي تغييرات متبقية.

---

<a id="multilingual-installer"></a>
## 🌍 مثبّت متعدد اللغات

أثناء التثبيت، يكتشف `customize.sh` تلقائياً لغة النظام في هاتفك (`persist.sys.locale` / `ro.product.locale`) ويطبع جميع رسائل الحالة والتحذيرات والتعليمات بلغتك الأم (**20 لغة**، مع الإنجليزية كلغة احتياطية):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 ادعم المشروع

وراء كل إصدار عشرات الساعات من العمل: استخراج ملفات النظام الرسمية CN HyperOS 4/3، وتكييف بيئة تشغيل Rust/Flutter، واختبار التوافق مع Magisk/KernelSU/APatch، وصيانة 20 لغة — **مجاني 100% وبدون أي إعلانات**.

> 💭 *حتى المساهمة الصغيرة ليست مجرد تحويل مالي — بل هي إشارة إلى أن الرسوم المتحركة الرائدة السلسة تجلب البهجة لشاشتك كل يوم، وأفضل دافع لإطلاق تحديثات HyperOS الجديدة بشكل أسرع.*

* 💳 **بطاقة دولية (Mastercard):** `5324 1030 0026 8490` *(خارج روسيا)*
* 💳 **بطاقة روسية (МИР):** `2204 3206 8152 8073` *(روسيا)*
* 📱 **داخل الوحدة:** اضغط على زر **WebUI** في بطاقة الوحدة (قبل زر Update) لفتح **نافذة التشخيص الفاتحة** (تفحص Hybrid-Mount و`com.miui.home` ودور HOME و`umount_modules` وبيئة Rust وحماية Theme DRM)، واضغط على **`$`** في البطاقة (أو رابط `DONATE.md` داخل WebUI) لفتح صفحة الدعم.
* 📄 **التفاصيل الكاملة:** [DONATE.md](../DONATE.md) (تتم مزامنة طرق الدفع عبر [`donate.json`](../donate.json)).

---

## ❓ الأسئلة الشائعة (FAQ)

<details>
<summary><b>هل سيعمل هذا على POCO F9 / F8 / F7 / F6 / X8 Pro / M8؟</b></summary>

نعم! تم تصميمه لأجهزة POCO التي تعمل برومات HyperOS 3 / HyperOS 4 العالمية (Global أو EEA أو RU أو ID أو TR أو TW). يقوم بإخفاء `MiLauncherGlobal` بدون تعديل النظام ويحقن `HyperOSLauncher` (`com.miui.home`) مع أذونات `privapp-permissions` وتراكب Recents الصحيحين.
</details>

<details>
<summary><b>لماذا حجم HyperOS 4 (~157 ميجابايت) أكبر من HyperOS 3 (~97 ميجابايت)؟</b></summary>

بدءاً من HyperOS 4، نقلت Xiaomi أجزاء من المشغل إلى محرك **Rust/Flutter**. يحتوي `HyperOSLauncher.apk` على مكتبات أصلية مجمعة مسبقاً (`libapp.so` + `libapp_launcher.so` بحجم ~61 ميجابايت) بالإضافة إلى ملفات السمة والأيقونات الصينية، بينما يستخدم `hyperos.rustruntime.v5` المدمج في النظام.
</details>

<details>
<summary><b>هل يعمل زر "Update" في KernelSU / Magisk؟</b></summary>

نعم! يتضمن كل إصدار ملف `updateJson` يشير مباشرة إلى `update.json` (HOS4) أو `update-hos3.json` (HOS3). ما عليك سوى الضغط على **Update** داخل مدير الروت عند صدور نسخة جديدة من المشغّل.
</details>

<details>
<summary><b>لماذا كان يظهر مؤشر تحميل على سطح المكتب عند فتح القفل بعد فترة خمول طويلة؟</b></summary>

هذا السلوك **ليس** طبيعياً. في HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter)، تتسبب الملفات القديمة غير الموقعة في `/data/system/theme/miui_mod_icons` بتفعيل فحص `ThemeReceiver-drm` كل ~8 ساعات (`DRM_ERROR_ASSET_NOT_MATCH` ← `CONFIG_THEME_CHANGED`)، مما يجبر محرك Flutter على إعادة التحميل عند فتح القفل. يقوم **POCOCNLauncher** الآن بتنظيف ذلك تلقائياً عند التثبيت وكل إقلاع وعبر **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>الكلمات المفتاحية والوسوم (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
