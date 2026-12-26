<div align="center">

# 🚀 POCOCNLauncher — HyperOS CN Launcher อย่างเป็นทางการสำหรับ POCO

**แทนที่ Global POCO Launcher ที่ถูกตัดทอนด้วย HyperOS System Launcher เวอร์ชันจีน (`com.miui.home`) ที่ลื่นไหลและฟีเจอร์ครบครันบน HyperOS 3 และ HyperOS 4**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **อ่านในภาษาของคุณ (20 ภาษา):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · **ไทย** · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Xiaomi CN Launcher on Global HyperOS" width="640" />

</div>

---

## ✨ ทำไมคุณถึงต้องใช้ POCOCNLauncher?

หากคุณใช้สมาร์ตโฟน **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, ซีรีส์ M8 ฯลฯ) บนรอม HyperOS Global, EEA หรือ RU คุณคงทราบดีว่า **POCO Launcher** (`com.mi.android.globallauncher`) ถูกจำกัดฟีเจอร์ไว้มากเมื่อเทียบกับ **HyperOS System Launcher** (`com.miui.home`) รุ่นเรือธงของ Xiaomi:

* 🐌 **ขาดแอนิเมชันระดับเรือธง** — ไม่มีฟิสิกส์การเปิด/ปิดแอปที่ลื่นไหล ไม่มีเอฟเฟกต์เบลอ/กระจก และมีตัวเลือกการปรับแต่งน้อยกว่า
* 📁 **โฟลเดอร์และเลย์เอาต์มีจำกัด** — ไม่มีโฟลเดอร์ขยายใหญ่ XXL ไม่สามารถปรับขนาดไอคอนขั้นสูงได้ และไม่มีหน้าแอปล่าสุด (Recents) แบบซ้อนกันสไตล์ iOS
* 🎨 **กรอบไอคอนเวอร์ชัน Global** — มีกรอบสีขาว/สีต่างๆ ที่ดูไม่สวยรอบไอคอนแอปภายนอก แทนที่จะเป็นไอคอน HyperOS จีนที่สะอาดตา
* ⚠️ **ติดตั้ง APK ด้วยตนเองไม่สำเร็จ** — การติดตั้ง `MiuiHome.apk` ด้วยตนเองจะเกิดข้อผิดพลาด `INSTALL_FAILED_CONFLICTING_PROVIDER`, ขาดสิทธิ์ `priv-app` หรือการนำทางด้วยท่าทาง (Recents) ใช้งานไม่ได้

**POCOCNLauncher** แก้ปัญหาทั้งหมดนี้ได้ใน**คลิกเดียว**ในรูปแบบโมดูล root แบบ systemless ที่สะอาด — **ไม่ต้องแฟลชรอมใหม่ และถอดถอนกลับได้ 100%!**

---

## 🔥 ฟีเจอร์หลัก

| ฟีเจอร์ | POCO Launcher เดิม (Stock) | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **ฟิสิกส์การเปิดและปิดแอป** | พื้นฐาน | ✨ **แอนิเมชัน HyperOS ระดับเรือธงที่ลื่นไหล** |
| **หน้าแอปล่าสุด / ตัวจัดการงาน (Recents)** | แนวตั้ง / พื้นฐาน | 📱 **แบบซ้อน (สไตล์ iOS), แนวนอน และตาราง** |
| **ซูเปอร์โฟลเดอร์ (XXL / 2x2 / 3x3)** | ❌ จำกัด | ✅ **รองรับเต็มรูปแบบ** |
| **ไอคอน CN และธีมเริ่มต้น** | ขอบสีขาว | 🎨 **ไอคอน CN อย่างเป็นทางการที่สะอาดตา (ไม่มีขอบ)** |
| **การนำทางด้วยท่าทาง & Recents Overlay** | เดิมจากโรงงาน | ✅ **ตั้งค่าอัตโนมัติ (`ro.miui.product.home`)** |
| **การรองรับ Root Manager** | — | 🛡️ **Magisk, KernelSU, KSU-Next และ APatch** |
| **อัปเดตโมดูลในแตะเดียว** | — | 🔄 **อัปเดตอัตโนมัติผ่าน `updateJson` ในตัว** |
| **ภาษาของตัวติดตั้ง** | — | 🌍 **ตรวจจับภาษาของระบบอัตโนมัติ (20 ภาษา)** |

---

## 📦 ระบบเวอร์ชัน: HyperOS 3 เทียบกับ HyperOS 4

HyperOS 3 และ HyperOS 4 ใช้สถาปัตยกรรมลอนเชอร์ที่แตกต่างกันโดยสิ้นเชิง ดังนั้น **POCOCNLauncher** จึงดูแลสาขาเวอร์ชันเฉพาะ 2 สาขา โดยใช้หมายเลขเวอร์ชันจริงจาก APK ลอนเชอร์อย่างเป็นทางการ:

| สาขา | รูปแบบเวอร์ชัน | เวอร์ชันปัจจุบัน | สถาปัตยกรรม | ระบบเป้าหมาย |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (ใช้รันไทม์ระบบ) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (บิลด์เสถียรสุดท้ายของ HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **อัปเดตอัตโนมัติแยกตามสาขาอย่างชาญฉลาด:**
> * การติดตั้ง **`HOS4_*`** จะกำหนดค่า `update.json` — เมื่อกด **Update** ใน KernelSU / Magisk / APatch จะดึงเฉพาะรีลีสใหม่ของ **HyperOS 4** เท่านั้น
> * การติดตั้ง **`HOS3_*`** จะกำหนดค่า `update-hos3.json` — เมื่อกด **Update** จะช่วยให้คุณอยู่บนสาขา **HyperOS 3** ได้อย่างปลอดภัย!

---

## 📥 ดาวน์โหลดและติดตั้ง

### 1. ดาวน์โหลดไฟล์ ZIP ที่ตรงกับรอมของคุณ
👉 ไปที่ [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) แล้วดาวน์โหลด:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — สำหรับ **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — สำหรับ **HyperOS 3**

### 2. แฟลชใน Root Manager ของคุณ
* **Magisk / APatch:** เปิด Manager → **Modules** → **Install from storage** → เลือกไฟล์ ZIP → **Reboot**
* **KernelSU / KernelSU-Next:**
  1. *(แนะนำสำหรับ KSU-Next)* ตรวจสอบว่าได้ติดตั้ง metamodule เช่น **Hybrid-Mount** (หรือ OverlayFS) แล้ว เพื่อให้เมานต์ `/product/priv-app` ได้อย่างถูกต้อง
  2. เปิด KernelSU → **Modules** → **Install** → เลือกไฟล์ ZIP → **Reboot**
  3. ในการบูตครั้งแรก โมดูลจะตั้งค่า `com.miui.home` เป็นบทบาท `HOME` เริ่มต้นโดยอัตโนมัติ และกำหนดค่า `umount_modules=false` สำหรับ `com.miui.home` ใน KSU!

> ⚠️ **หมายเหตุสำหรับผู้ใช้ Hybrid-Mount เมื่ออัปเดต:** หลังจากอัปเดตโมดูล ให้รันคำสั่ง `sync; sync` ก่อนรีบูต (หรือรีบูตสองครั้ง) เพื่อให้แน่ใจว่า F2FS ได้เขียนไฟล์ APK ที่เมานต์ทั้งหมดลงดิสก์อย่างสมบูรณ์

### 3. วิธีถอนการติดตั้ง / กู้คืน POCO Launcher
ต้องการกลับไปใช้แบบเดิมหรือไม่? เพียง**ปิดการใช้งานหรือลบ** `POCO CN Launcher` ใน Magisk / KernelSU / APatch แล้ว**รีบูต** POCO Launcher เดิมของคุณจะถูกกู้คืนทันทีโดยไม่มีไฟล์ตกค้าง

---

<a id="multilingual-installer"></a>
## 🌍 ตัวติดตั้งหลายภาษา

ระหว่างการติดตั้ง `customize.sh` จะตรวจจับโลแคลของระบบในโทรศัพท์ของคุณโดยอัตโนมัติ (`persist.sys.locale` / `ro.product.locale`) และแสดงข้อความสถานะ คำเตือน และคำแนะนำทั้งหมดในภาษาของคุณ (**20 ภาษา** โดยมีภาษาอังกฤษเป็นค่าสำรอง):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 สนับสนุนโปรเจกต์

เบื้องหลังทุกรีลีสคือการทำงานหลายสิบชั่วโมง ทั้งการแยกไฟล์เฟิร์มแวร์ CN HyperOS 4/3 อย่างเป็นทางการ การปรับแต่งรันไทม์ Rust/Flutter การทดสอบความเข้ากันได้กับ Magisk/KernelSU/APatch และการดูแลรักษาทั้ง 20 ภาษา — **ฟรี 100% และไม่มีโฆษณาเลยแม้แต่ชิ้นเดียว**

> 💭 *แม้การสนับสนุนเล็กๆ น้อยๆ ก็ไม่ใช่แค่การโอนเงิน — แต่มันคือสัญญาณบอกว่าแอนิเมชันระดับเรือธงที่ลื่นไหลช่วยสร้างความสุขให้หน้าจอของคุณในทุกๆ วัน และเป็นแรงผลักดันที่ดีที่สุดในการปล่อยอัปเดต HyperOS ใหม่ๆ ให้เร็วขึ้น*

* 💳 **บัตรต่างประเทศ (Mastercard):** `5324 1030 0026 8490` *(นอกประเทศรัสเซีย)*
* 💳 **บัตรรัสเซีย (МИР):** `2204 3206 8152 8073` *(รัสเซีย)*
* 📱 **ภายในโมดูล:** แตะ **WebUI** บนการ์ดโมดูล (ก่อนปุ่ม Update) เพื่อเปิด**หน้าต่างวินิจฉัยธีมสว่าง** (ตรวจ Hybrid-Mount, `com.miui.home`, บทบาท HOME, `umount_modules`, Rust runtime และการป้องกัน Theme DRM) และแตะ **`$`** บนการ์ด (หรือ `DONATE.md` ใน WebUI) เพื่อเปิดหน้าสนับสนุน
* 📄 **รายละเอียดทั้งหมด:** [DONATE.md](../DONATE.md) (ช่องทางการชำระเงินซิงค์ผ่าน [`donate.json`](../donate.json))

---

## ❓ คำถามที่พบบ่อย (FAQ)

<details>
<summary><b>โมดูลนี้ใช้งานได้กับ POCO F9 / F8 / F7 / F6 / X8 Pro / M8 หรือไม่?</b></summary>

ได้! โมดูลนี้ออกแบบมาสำหรับอุปกรณ์ POCO ที่ใช้รอม HyperOS 3 / HyperOS 4 แบบ Global, EEA, RU, ID, TR หรือ TW โดยจะซ่อน `MiLauncherGlobal` แบบ systemless และฉีด `HyperOSLauncher` (`com.miui.home`) พร้อม `privapp-permissions` และ Recents overlay ที่ถูกต้อง
</details>

<details>
<summary><b>ทำไม HyperOS 4 จึงมีขนาดใหญ่กว่า (~157 MB) เมื่อเทียบกับ HyperOS 3 (~97 MB)?</b></summary>

ตั้งแต่ HyperOS 4 Xiaomi ได้ย้ายบางส่วนของ Launcher ไปยัง **Rust/Flutter** ทำให้ `HyperOSLauncher.apk` มีไลบรารีเนทีฟ AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) และทรัพยากรธีม/ไอคอน CN ของ HyperOS 4 โดยใช้ `hyperos.rustruntime.v5` ที่ติดมากับ ROM
</details>

<details>
<summary><b>ปุ่ม "Update" ใน KernelSU / Magisk ใช้งานได้หรือไม่?</b></summary>

ใช้งานได้! ทุกรีลีสมี `updateJson` ที่ชี้ไปยัง `update.json` (HOS4) หรือ `update-hos3.json` (HOS3) โดยตรง เพียงแตะ **Update** ภายใน root manager ของคุณเมื่อมีลอนเชอร์เวอร์ชันใหม่ออกมา
</details>

<details>
<summary><b>ทำไมบางครั้งมีไอคอนหมุนโหลดหน้าจอโฮมเมื่อปลดล็อกหลังไม่ได้ใช้นาน?</b></summary>

อาการนี้ **ไม่ใช่** พฤติกรรมปกติ บน HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter) ไฟล์เก่าที่ไม่ได้ลงนามใน `/data/system/theme/miui_mod_icons` จะกระตุ้น `ThemeReceiver-drm` ทุก ~8 ชั่วโมง (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`) ทำให้ Flutter โหลดใหม่เมื่อปลดล็อก ปัจจุบัน **POCOCNLauncher** ล้างและป้องกันให้อัตโนมัติตอนติดตั้ง ทุกครั้งที่บูต และผ่าน **Action** / **WebUI**
</details>

---

<details>
<summary>🔍 <b>คำค้นหาและแท็ก (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
