<div align="center">

# 🚀 POCOCNLauncher — لانچر رسمی HyperOS چین برای POCO

**لانچر محدود Global POCO را با لانچر سیستمی روان و پرقابلیت HyperOS چین (`com.miui.home`) روی HyperOS 3 و HyperOS 4 جایگزین کنید.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **به زبان خودتان بخوانید (۲۰ زبان):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **فارسی**

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Xiaomi CN Launcher on Global HyperOS" width="640" />

</div>

---

## ✨ چرا به POCOCNLauncher نیاز دارید؟

اگر از گوشی هوشمند **POCO** (مانند POCO F9 / F9 Pro / F9 Ultra، F8 / F8 Pro / F8 Ultra، F7، F6، X8 / X8 Pro، X7، سری M8 و غیره) روی رام‌های Global، EEA یا RU HyperOS استفاده می‌کنید، می‌دانید که **POCO Launcher** (`com.mi.android.globallauncher`) در مقایسه با لانچر پرچم‌دار **HyperOS System Launcher** (`com.miui.home`) شیائومی بسیار محدود شده است:

* 🐌 **نبود انیمیشن‌های پرچم‌دار** — بدون فیزیک روان باز و بسته شدن برنامه‌ها، بدون افکت‌های بلور/شیشه‌ای و با گزینه‌های شخصی‌سازی کمتر.
* 📁 **پوشه‌ها و چیدمان محدود** — بدون پوشه‌های بزرگ XXL، بدون تنظیم پیشرفته اندازه آیکون‌ها و بدون نمای برنامه‌های اخیر (Recents) پشته‌ای/سبک iOS.
* 🎨 **حاشیه‌های آیکون Global** — قاب‌های سفید/رنگی ناخوشایند دور آیکون‌های شخص ثالث به جای آیکون‌های تمیز HyperOS چین.
* ⚠️ **نصب دستی APK ناموفق است** — نصب دستی `MiuiHome.apk` با خطای `INSTALL_FAILED_CONFLICTING_PROVIDER`، نبود مجوزهای `priv-app` یا خراب شدن ناوبری ژستی (Recents) کرش می‌کند.

**POCOCNLauncher** همه این موارد را با **یک کلیک** و به صورت یک ماژول روت تمیز و بدون تغییر در پارتیشن سیستم (systemless) حل می‌کند — **بدون نیاز به فلش رام و ۱۰۰٪ قابل بازگشت!**

---

## 🔥 ویژگی‌های کلیدی

| ویژگی | پوکو لانچر پیش‌فرض (Stock) | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **فیزیک باز و بسته شدن برنامه‌ها** | پایه | ✨ **انیمیشن‌های روان پرچم‌دار HyperOS** |
| **برنامه‌های اخیر / مدیریت وظایف (Recents)** | عمودی / پایه | 📱 **پشته‌ای (سبک iOS)، افقی و شبکه‌ای** |
| **سوپر پوشه‌ها (XXL / 2x2 / 3x3)** | ❌ محدود | ✅ **پشتیبانی کامل** |
| **آیکون‌های چین و تم پیش‌فرض** | حاشیه سفید | 🎨 **آیکون‌های رسمی و تمیز CN (بدون حاشیه)** |
| **ناوبری ژستی و لایه Recents** | پیش‌فرض کارخانه | ✅ **پیکربندی خودکار (`ro.miui.product.home`)** |
| **پشتیبانی از مدیران روت** | — | 🛡️ **Magisk، KernelSU، KSU-Next و APatch** |
| **به‌روزرسانی تک‌کلیکی ماژول** | — | 🔄 **آپدیت خودکار داخلی با `updateJson`** |
| **زبان نصب‌کننده** | — | 🌍 **تشخیص خودکار زبان سیستم (۲۰ زبان)** |

---

## 📦 نسخه‌بندی: HyperOS 3 در برابر HyperOS 4

HyperOS 3 و HyperOS 4 از معماری‌های کاملاً متفاوتی برای لانچر استفاده می‌کنند؛ بنابراین **POCOCNLauncher** دو شاخه انتشار مجزا را با استفاده از نسخه دقیق APK رسمی لانچر نگهداری می‌کند:

| شاخه | فرمت نسخه | انتشار فعلی | معماری | سیستم هدف |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (ران‌تایم سیستم) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (آخرین بیلد پایدار HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **به‌روزرسانی خودکار هوشمند بر اساس شاخه:**
> * نصب **`HOS4_*`** فایل `update.json` را تنظیم می‌کند — زدن دکمه **Update** در KernelSU / Magisk / APatch فقط نسخه‌های جدیدتر **HyperOS 4** را دریافت خواهد کرد.
> * نصب **`HOS3_*`** فایل `update-hos3.json` را تنظیم می‌کند — زدن دکمه **Update** شما را با اطمینان روی شاخه **HyperOS 3** نگه می‌دارد!

---

## 📥 دانلود و نصب

### ۱. فایل ZIP مناسب رام خود را دانلود کنید
👉 به [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) بروید و دانلود کنید:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — برای **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — برای **HyperOS 3**

### ۲. در مدیر روت خود فلش کنید
* **Magisk / APatch:** برنامه مدیریت را باز کنید ← **Modules** ← **Install from storage** ← فایل ZIP را انتخاب کنید ← **Reboot**.
* **KernelSU / KernelSU-Next:**
  1. *(توصیه‌شده برای KSU-Next)* مطمئن شوید یک متاماژول مانند **Hybrid-Mount** (یا OverlayFS) نصب است تا `/product/priv-app` به درستی مانت شود.
  2. KernelSU را باز کنید ← **Modules** ← **Install** ← فایل ZIP را انتخاب کنید ← **Reboot**.
  3. در اولین بوت، ماژول به طور خودکار `com.miui.home` را به عنوان نقش پیش‌فرض `HOME` تنظیم کرده و `umount_modules=false` را برای `com.miui.home` در KSU پیکربندی می‌کند!

> ⚠️ **نکته برای کاربران Hybrid-Mount هنگام به‌روزرسانی:** پس از آپدیت ماژول، قبل از ریبوت دستور `sync; sync` را اجرا کنید (یا دو بار ریبوت کنید) تا مطمئن شوید F2FS تمام فایل‌های APK مانت‌شده را به طور کامل ذخیره کرده است.

### ۳. نحوه حذف / بازگرداندن POCO Launcher
می‌خواهید به حالت قبل برگردید؟ کافیست `POCO CN Launcher` را در Magisk / KernelSU / APatch **غیرفعال یا حذف** کرده و **ریبوت** کنید. لانچر اصلی POCO شما فوراً بدون هیچ تغییر باقی‌مانده‌ای بازیابی می‌شود.

---

<a id="multilingual-installer"></a>
## 🌍 نصب‌کننده چندزبانه

هنگام نصب، `customize.sh` به طور خودکار زبان سیستم گوشی شما (`persist.sys.locale` / `ro.product.locale`) را تشخیص می‌دهد و تمام پیام‌های وضعیت، هشدارها و دستورالعمل‌ها را به زبان مادری شما چاپ می‌کند (**۲۰ زبان**، با زبان انگلیسی به عنوان پشتیبان):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 حمایت از پروژه

پشت هر نسخه، ده‌ها ساعت کار وجود دارد: استخراج فریمور رسمی CN HyperOS 4/3، سازگار کردن زمان اجرا (runtime) Rust/Flutter، آزمایش سازگاری با Magisk/KernelSU/APatch و نگهداری ۲۰ زبان — **۱۰۰٪ رایگان و بدون هیچ‌گونه تبلیغات**.

> 💭 *حتی یک حمایت کوچک فقط یک انتقال وجه نیست — این نشانه‌ای است که انیمیشن‌های روان پرچم‌دار هر روز به صفحه نمایش شما شادی می‌آورند، و بهترین انگیزه برای عرضه سریع‌تر آپدیت‌های جدید HyperOS است.*

* 💳 **کارت بین‌المللی (Mastercard):** `5324 1030 0026 8490` *(خارج از روسیه)*
* 💳 **کارت روسی (МИР):** `2204 3206 8152 8073` *(روسیه)*
* 📱 **داخل ماژول:** روی دکمه **WebUI** در کارت ماژول (قبل از دکمه Update) ضربه بزنید تا **پنجره عیب‌یابی روشن** باز شود (Hybrid-Mount، `com.miui.home`، نقش HOME، `umount_modules`، ران‌تایم Rust و محافظت Theme DRM)، و برای صفحه حمایت روی دکمه **`$`** در کارت ماژول (یا `DONATE.md` در WebUI) ضربه بزنید.
* 📄 **جزئیات کامل:** [DONATE.md](../DONATE.md) (روش‌های پرداخت از طریق [`donate.json`](../donate.json) همگام‌سازی می‌شوند).

---

## ❓ پرسش‌های متداول (FAQ)

<details>
<summary><b>آیا روی POCO F9 / F8 / F7 / F6 / X8 Pro / M8 کار می‌کند؟</b></summary>

بله! این ماژول برای دستگاه‌های POCO با رام‌های Global، EEA، RU، ID، TR یا TW HyperOS 3 / HyperOS 4 طراحی شده است. این ماژول `MiLauncherGlobal` را به صورت systemless مخفی می‌کند و `HyperOSLauncher` (`com.miui.home`) را با `privapp-permissions` و لایه Recents صحیح تزریق می‌نماید.
</details>

<details>
<summary><b>چرا نسخه HyperOS 4 (~157 مگابایت) از HyperOS 3 (~97 مگابایت) بزرگ‌تر است؟</b></summary>

از HyperOS 4، شیائومی بخشی از لانچر را به موتور **Rust/Flutter** منتقل کرده است. `HyperOSLauncher.apk` شامل کتابخانه‌های بومی کامپایل‌شده AOT (`libapp.so` + `libapp_launcher.so` حدود 61 مگابایت) و منابع تم/آیکون CN است و از `hyperos.rustruntime.v5` داخلی رام استفاده می‌کند.
</details>

<details>
<summary><b>آیا دکمه "Update" در KernelSU / Magisk کار می‌کند؟</b></summary>

بله! هر نسخه شامل `updateJson` است که مستقیماً به `update.json` (HOS4) یا `update-hos3.json` (HOS3) اشاره می‌کند. هر زمان نسخه جدیدی از لانچر منتشر شد، کافیست داخل مدیر روت خود روی **Update** ضربه بزنید.
</details>

<details>
<summary><b>چرا پس از مدتی استفاده نکردن، هنگام باز کردن قفل اسپینر بارگذاری دسکتاپ ظاهر می‌شد؟</b></summary>

این رفتار **عادی نیست**. در HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter)، فایل‌های قدیمی بدون امضا در `/data/system/theme/miui_mod_icons` هر حدود ۸ ساعت بررسی `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`) را فعال می‌کنند و باعث بارگذاری مجدد موتور Flutter هنگام باز کردن قفل می‌شوند. **POCOCNLauncher** اکنون هنگام نصب، در هر بوت و از طریق **Action** / **WebUI** آن را به‌طور خودکار پاک‌سازی می‌کند.
</details>

---

<details>
<summary>🔍 <b>کلمات کلیدی و برچسب‌ها (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
