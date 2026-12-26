<div align="center">

# 🚀 POCOCNLauncher — POCO के लिए आधिकारिक HyperOS CN लॉन्चर

**HyperOS 3 और HyperOS 4 पर सीमित Global POCO Launcher को स्मूद और फीचर-रिच चीनी HyperOS System Launcher (`com.miui.home`) से बदलें।**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **अपनी भाषा में पढ़ें (20 भाषाएँ):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · **हिन्दी** · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Xiaomi CN Launcher on Global HyperOS" width="640" />

</div>

---

## ✨ आपको POCOCNLauncher की आवश्यकता क्यों है?

यदि आप Global, EEA या RU HyperOS ROM पर **POCO** स्मार्टफोन (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, M8-सीरीज़ आदि) का उपयोग करते हैं, तो आप जानते हैं कि Xiaomi के फ्लैगशिप **HyperOS System Launcher** (`com.miui.home`) की तुलना में **POCO Launcher** (`com.mi.android.globallauncher`) बहुत सीमित है:

* 🐌 **फ्लैगशिप एनिमेशन की कमी** — स्मूद ऐप ओपन/क्लोज़ फ़िज़िक्स नहीं, ब्लर/ग्लास ट्रांज़िशन नहीं, और कस्टमाइज़ेशन विकल्प भी कम।
* 📁 **सीमित फ़ोल्डर और लेआउट** — बड़े XXL फ़ोल्डर नहीं, एडवांस्ड आइकन साइज़िंग नहीं, और स्टैक्ड/iOS-स्टाइल Recents नहीं।
* 🎨 **Global आइकन बॉर्डर** — साफ-सुथरे चीनी HyperOS आइकन के बजाय थर्ड-पार्टी आइकन के चारों ओर भद्दे सफ़ेद/रंगीन फ्रेम।
* ⚠️ **मैन्युअल APK इंस्टॉल विफल होते हैं** — `MiuiHome.apk` को मैन्युअल रूप से इंस्टॉल करने पर `INSTALL_FAILED_CONFLICTING_PROVIDER`, `priv-app` अनुमतियों की कमी, या टूटे हुए जेस्चर नेविगेशन (Recents) के साथ क्रैश हो जाता है।

**POCOCNLauncher** इन सभी समस्याओं को **एक क्लिक** में एक साफ, सिस्टमलेस रूट मॉड्यूल के रूप में हल करता है — **किसी ROM फ्लैशिंग की आवश्यकता नहीं, और 100% रिवर्सिबल!**

---

## 🔥 मुख्य विशेषताएँ

| विशेषता | स्टॉक POCO Launcher | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **ऐप खोलने और बंद करने की फ़िज़िक्स** | बेसिक | ✨ **फ्लैगशिप HyperOS स्मूद एनिमेशन** |
| **Recents / टास्क मैनेजर** | वर्टिकल / बेसिक | 📱 **स्टैक्ड (iOS-स्टाइल), हॉरिज़ॉन्टल और ग्रिड** |
| **सुपर फ़ोल्डर (XXL / 2x2 / 3x3)** | ❌ सीमित | ✅ **पूर्ण समर्थन** |
| **CN आइकन और डिफ़ॉल्ट थीम** | सफ़ेद बॉर्डर | 🎨 **साफ़ आधिकारिक CN आइकन (बिना बॉर्डर)** |
| **जेस्चर नेविगेशन और Recents ओवरले** | स्टॉक | ✅ **ऑटो-कॉन्फ़िगर (`ro.miui.product.home`)** |
| **रूट मैनेजर सपोर्ट** | — | 🛡️ **Magisk, KernelSU, KSU-Next और APatch** |
| **वन-टैप मॉड्यूल अपडेट** | — | 🔄 **बिल्ट-इन `updateJson` ऑटो-अपडेट** |
| **इंस्टॉलर भाषा** | — | 🌍 **सिस्टम भाषा का स्वतः पता लगाता है (20 भाषाएँ)** |

---

## 📦 वर्ज़निंग: HyperOS 3 बनाम HyperOS 4

HyperOS 3 और HyperOS 4 पूरी तरह से अलग लॉन्चर आर्किटेक्चर का उपयोग करते हैं, इसलिए **POCOCNLauncher** आधिकारिक लॉन्चर APK के सटीक वर्ज़न का उपयोग करते हुए दो समर्पित रिलीज़ ब्रांच बनाए रखता है:

| ब्रांच | वर्ज़न फ़ॉर्मैट | वर्तमान रिलीज़ | आर्किटेक्चर | लक्षित सिस्टम |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (सिस्टम रनटाइम) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (अंतिम स्थिर HOS3 बिल्ड) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **स्मार्ट ब्रांच ऑटो-अपडेट:**
> * **`HOS4_*`** इंस्टॉल करने पर `update.json` कॉन्फ़िगर होता है — KernelSU / Magisk / APatch में **Update** दबाने पर केवल नए **HyperOS 4** रिलीज़ ही डाउनलोड होंगे।
> * **`HOS3_*`** इंस्टॉल करने पर `update-hos3.json` कॉन्फ़िगर होता है — **Update** दबाने पर आप सुरक्षित रूप से **HyperOS 3** ब्रांच पर बने रहते हैं!

---

## 📥 डाउनलोड और इंस्टॉलेशन

### 1. अपने ROM के लिए सही ZIP डाउनलोड करें
👉 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) पर जाएँ और डाउनलोड करें:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — **HyperOS 4** के लिए
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — **HyperOS 3** के लिए

### 2. अपने रूट मैनेजर में फ्लैश करें
* **Magisk / APatch:** Manager खोलें → **Modules** → **Install from storage** → ZIP चुनें → **Reboot**।
* **KernelSU / KernelSU-Next:**
  1. *(KSU-Next के लिए अनुशंसित)* सुनिश्चित करें कि **Hybrid-Mount** (या OverlayFS) जैसा कोई मेटामॉड्यूल इंस्टॉल है ताकि `/product/priv-app` ठीक से माउंट हो सके।
  2. KernelSU खोलें → **Modules** → **Install** → ZIP चुनें → **Reboot**।
  3. पहले बूट पर, मॉड्यूल स्वचालित रूप से `com.miui.home` को आपका डिफ़ॉल्ट `HOME` रोल सेट कर देता है और KSU में `com.miui.home` के लिए `umount_modules=false` कॉन्फ़िगर करता है!

> ⚠️ **अपडेट करते समय Hybrid-Mount उपयोगकर्ताओं के लिए नोट:** मॉड्यूल अपडेट करने के बाद, रीबूट करने से पहले `sync; sync` चलाएँ (या दो बार रीबूट करें) ताकि F2FS सभी माउंट की गई APK फ़ाइलों को साफ़ तौर पर फ्लश कर दे।

### 3. अनइंस्टॉल कैसे करें / POCO Launcher कैसे पुनर्स्थापित करें
वापस जाना चाहते हैं? बस Magisk / KernelSU / APatch में `POCO CN Launcher` को **डिसेबल या रिमूव** करें और **रीबूट** करें। आपका मूल POCO Launcher बिना किसी बचे हुए बदलाव के तुरंत पुनर्स्थापित हो जाएगा।

---

<a id="multilingual-installer"></a>
## 🌍 बहुभाषी इंस्टॉलर

इंस्टॉलेशन के दौरान, `customize.sh` स्वचालित रूप से आपके फ़ोन के सिस्टम लोकेल (`persist.sys.locale` / `ro.product.locale`) का पता लगाता है और सभी स्टेटस संदेश, चेतावनियाँ और निर्देश आपकी मातृभाषा में प्रिंट करता है (**20 भाषाएँ**, अंग्रेज़ी फ़ॉलबैक के साथ):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 प्रोजेक्ट का समर्थन करें

हर रिलीज़ के पीछे दर्जनों घंटों की मेहनत होती है: आधिकारिक CN HyperOS 4/3 फ़र्मवेयर निकालना, Rust/Flutter रनटाइम को अनुकूलित करना, Magisk/KernelSU/APatch संगतता का परीक्षण करना, और 20 भाषाओं को बनाए रखना — **100% मुफ़्त और शून्य विज्ञापनों के साथ**।

> 💭 *एक छोटा सा योगदान भी केवल एक ट्रांसफ़र नहीं है — यह इस बात का संकेत है कि स्मूद फ्लैगशिप एनिमेशन हर दिन आपकी स्क्रीन पर खुशी लाते हैं, और नए HyperOS अपडेट तेज़ी से लाने की सबसे अच्छी प्रेरणा है।*

* 💳 **अंतर्राष्ट्रीय कार्ड (Mastercard):** `5324 1030 0026 8490` *(रूस के बाहर)*
* 💳 **रूसी कार्ड (МИР):** `2204 3206 8152 8073` *(रूस)*
* 📱 **मॉड्यूल के अंदर:** **लाइट-थीम डायग्नोस्टिक्स विंडो** खोलने के लिए मॉड्यूल कार्ड पर **WebUI** (Update से पहले) टैप करें (Hybrid-Mount, `com.miui.home`, HOME भूमिका, `umount_modules`, Rust रनटाइम और Theme DRM सुरक्षा), और सहायता पेज के लिए कार्ड पर **`$`** (या WebUI में `DONATE.md`) टैप करें।
* 📄 **पूरा विवरण:** [DONATE.md](../DONATE.md) (भुगतान विधियाँ [`donate.json`](../donate.json) के माध्यम से सिंक होती हैं)।

---

## ❓ अक्सर पूछे जाने वाले प्रश्न (FAQ)

<details>
<summary><b>क्या यह POCO F9 / F8 / F7 / F6 / X8 Pro / M8 पर काम करेगा?</b></summary>

हाँ! इसे Global, EEA, RU, ID, TR, या TW HyperOS 3 / HyperOS 4 ROM चलाने वाले POCO उपकरणों के लिए डिज़ाइन किया गया है। यह सिस्टमलेस तरीके से `MiLauncherGlobal` को छुपाता है और सही `privapp-permissions` तथा Recents ओवरले के साथ `HyperOSLauncher` (`com.miui.home`) को इंजेक्ट करता है।
</details>

<details>
<summary><b>HyperOS 4 (~157 MB) का आकार HyperOS 3 (~97 MB) से बड़ा क्यों है?</b></summary>

HyperOS 4 से Xiaomi ने लॉन्चर के कुछ हिस्सों को **Rust/Flutter** इंजन पर स्थानांतरित किया है। `HyperOSLauncher.apk` में AOT-कंपाइल नेटिव लाइब्रेरी (`libapp.so` + `libapp_launcher.so`, ~61 MB) और CN थीम/आइकन संसाधन शामिल हैं, और यह ROM के अंतर्निर्मित `hyperos.rustruntime.v5` का उपयोग करता है।
</details>

<details>
<summary><b>क्या KernelSU / Magisk में "Update" बटन काम करता है?</b></summary>

हाँ! हर रिलीज़ में `updateJson` शामिल होता है जो सीधे `update.json` (HOS4) या `update-hos3.json` (HOS3) की ओर इंगित करता है। जब भी नया लॉन्चर वर्ज़न रिलीज़ हो, बस अपने रूट मैनेजर के अंदर **Update** पर टैप करें।
</details>

<details>
<summary><b>लंबे समय बाद अनलॉक करने पर डेस्कटॉप पर लोडिंग स्पिनर क्यों दिखता था?</b></summary>

यह **सामान्य** व्यवहार नहीं है। HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter) पर `/data/system/theme/miui_mod_icons` में बची पुरानी अनसाइंड फ़ाइलें हर ~8 घंटे में `ThemeReceiver-drm` जांच (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`) ट्रिगर करती थीं, जिससे Flutter इंजन अनलॉक पर फिर से लोड होता था। **POCOCNLauncher** अब इंस्टॉलेशन, हर बूट और **Action** / **WebUI** में इसे स्वतः साफ़ करता है।
</details>

---

<details>
<summary>🔍 <b>कीवर्ड और टैग (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
