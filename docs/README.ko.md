<div align="center">

# 🚀 POCOCNLauncher — POCO용 공식 HyperOS 중국판 런처

**HyperOS 3 및 HyperOS 4에서 기능이 제한된 글로벌 POCO 런처를 부드럽고 다기능인 중국판 HyperOS 시스템 런처(`com.miui.home`)로 교체하세요.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **원하는 언어로 읽기 (20개 언어):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · **한국어** · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — 글로벌 HyperOS에서 Xiaomi 중국판 런처 사용" width="640" />

</div>

---

## ✨ 왜 POCOCNLauncher가 필요할까요?

Global, EEA 또는 RU HyperOS ROM이 탑재된 **POCO** 스마트폰(POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, M8 시리즈 등)을 사용 중이라면, Xiaomi의 플래그십 **HyperOS 시스템 런처**(`com.miui.home`)에 비해 **POCO 런처**(`com.mi.android.globallauncher`)가 얼마나 심하게 제한되어 있는지 아실 것입니다:

* 🐌 **플래그십 애니메이션 부재** — 부드러운 앱 열기/닫기 물리 효과, 블러/글래스 전환 효과가 없으며 사용자 지정 옵션도 적습니다.
* 📁 **제한된 폴더 및 레이아웃** — 확대된 XXL 폴더, 고급 아이콘 크기 조절, 스택/iOS 스타일 최근 앱(Recents) 화면을 지원하지 않습니다.
* 🎨 **글로벌 아이콘 테두리** — 깔끔한 중국판 HyperOS 아이콘 대신 서드파티 앱 아이콘 주위에 투박한 흰색/색상 테두리가 붙습니다.
* ⚠️ **수동 APK 설치 실패** — `MiuiHome.apk`를 수동으로 설치하면 `INSTALL_FAILED_CONFLICTING_PROVIDER`, `priv-app` 권한 누락 또는 제스처 내비게이션(최근 앱) 오작동으로 인해 충돌합니다.

**POCOCNLauncher**는 깔끔한 시스템리스(systemless) 루트 모듈로서 이 모든 문제를 **원클릭**으로 해결합니다 — **롬 플래싱이 필요 없으며 100% 되돌릴 수 있습니다!**

---

## 🔥 주요 기능

| 기능 | 순정 POCO 런처 | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **앱 열기 및 닫기 물리 효과** | 기본 | ✨ **플래그십 HyperOS 부드러운 애니메이션** |
| **최근 앱 / 작업 관리자** | 세로 / 기본 | 📱 **스택(iOS 스타일), 가로 및 그리드** |
| **슈퍼 폴더 (XXL / 2x2 / 3x3)** | ❌ 제한됨 | ✅ **완벽 지원** |
| **중국판 아이콘 및 기본 테마** | 흰색 테두리 | 🎨 **깔끔한 공식 중국판 아이콘 (테두리 없음)** |
| **제스처 내비게이션 및 Recents 오버레이** | 순정 | ✅ **자동 구성 (`ro.miui.product.home`)** |
| **루트 관리자 지원** | — | 🛡️ **Magisk, KernelSU, KSU-Next 및 APatch** |
| **원탭 모듈 업데이트** | — | 🔄 **내장 `updateJson` 자동 업데이트** |
| **설치 프로그램 언어** | — | 🌍 **시스템 언어 자동 감지 (20개 언어)** |

---

## 📦 버전 체계: HyperOS 3 vs HyperOS 4

HyperOS 3와 HyperOS 4는 완전히 다른 런처 아키텍처를 사용하므로 **POCOCNLauncher**는 공식 런처 APK의 정확한 버전을 사용하여 두 개의 전용 릴리스 브랜치를 유지합니다:

| 브랜치 | 버전 형식 | 현재 릴리스 | 아키텍처 | 대상 시스템 |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (시스템 런타임) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (최종 안정 HOS3 빌드) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **스마트 브랜치 자동 업데이트:**
> * **`HOS4_*`** 를 설치하면 `update.json`이 구성되어 KernelSU / Magisk / APatch에서 **업데이트**를 누를 때 새로운 **HyperOS 4** 릴리스만 가져옵니다.
> * **`HOS3_*`** 를 설치하면 `update-hos3.json`이 구성되어 **업데이트**를 눌러도 안전하게 **HyperOS 3** 브랜치에 머무릅니다!

---

## 📥 다운로드 및 설치

### 1. ROM에 맞는 ZIP 파일 다운로드
👉 [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases)로 이동하여 다운로드하세요:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — **HyperOS 4**용
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — **HyperOS 3**용

### 2. 루트 관리자에서 플래싱
* **Magisk / APatch:** 관리자 열기 → **모듈** → **저장소에서 설치** → ZIP 선택 → **재부팅**.
* **KernelSU / KernelSU-Next:**
  1. *(KSU-Next 권장)* `/product/priv-app`이 올바르게 마운트되도록 **Hybrid-Mount**(또는 OverlayFS) 같은 메타모듈이 설치되어 있는지 확인하세요.
  2. KernelSU 열기 → **모듈** → **설치** → ZIP 선택 → **재부팅**.
  3. 첫 부팅 시 모듈이 자동으로 `com.miui.home`을 기본 `HOME` 역할로 설정하고 KSU에서 `com.miui.home`에 대해 `umount_modules=false`를 구성합니다!

> ⚠️ **업데이트 시 Hybrid-Mount 사용자 주의사항:** 모듈을 업데이트한 후 F2FS가 마운트된 모든 APK 파일을 깔끔하게 플러시하도록 재부팅 전에 `sync; sync`를 실행(또는 두 번 재부팅)하세요.

### 3. 제거 / POCO 런처 복원 방법
돌아가고 싶으신가요? Magisk / KernelSU / APatch에서 `POCO CN Launcher`를 **비활성화하거나 제거**하고 **재부팅**하기만 하면 됩니다. 원래의 POCO 런처가 흔적 없이 즉시 복원됩니다.

---

<a id="multilingual-installer"></a>
## 🌍 다국어 설치 프로그램

설치 중에 `customize.sh`가 휴대폰의 시스템 로케일(`persist.sys.locale` / `ro.product.locale`)을 자동으로 감지하여 모든 상태 메시지, 경고 및 안내를 모국어로 출력합니다(**20개 언어**, 기본 대체 언어는 영어):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 프로젝트 후원하기

모든 릴리스 뒤에는 공식 중국판 HyperOS 4/3 펌웨어 추출, Rust/Flutter 런타임 이식, Magisk/KernelSU/APatch 호환성 테스트, 20개 언어 유지 관리 등 수십 시간의 노력이 담겨 있습니다 — **광고 없이 100% 무료**로 제공됩니다.

> 💭 *작은 후원이라도 단순한 송금이 아닙니다 — 부드러운 플래그십 애니메이션이 매일 여러분의 화면에 즐거움을 준다는 신호이자, 새로운 HyperOS 업데이트를 더 빠르게 출시할 수 있는 최고의 원동력입니다.*

* 💳 **해외 카드 (Mastercard):** `5324 1030 0026 8490` *(러시아 외 지역)*
* 💳 **러시아 카드 (МИР):** `2204 3206 8152 8073` *(러시아)*
* 📱 **모듈 내부:** 모듈 카드의 **WebUI** 버튼(업데이트 버튼 왼쪽)을 눌러 **라이트 테마 진단 창**(Hybrid-Mount, `com.miui.home`, HOME 역할, `umount_modules`, Rust 런타임, Theme DRM 보호)을 열고, 카드의 **`$`** 버튼(또는 WebUI 내 `DONATE.md`)으로 후원 페이지를 열 수 있습니다.
* 📄 **전체 세부 정보:** [DONATE.md](../DONATE.md) (결제 수단은 [`donate.json`](../donate.json)을 통해 동기화됩니다).

---

## ❓ 자주 묻는 질문 (FAQ)

<details>
<summary><b>POCO F9 / F8 / F7 / F6 / X8 Pro / M8에서 작동하나요?</b></summary>

네! Global, EEA, RU, ID, TR 또는 TW HyperOS 3 / HyperOS 4 ROM을 실행하는 POCO 기기용으로 설계되었습니다. `MiLauncherGlobal`을 시스템리스 방식으로 숨기고 올바른 `privapp-permissions` 및 Recents 오버레이와 함께 `HyperOSLauncher`(`com.miui.home`)를 적용합니다.
</details>

<details>
<summary><b>HyperOS 4(~157 MB)가 HyperOS 3(~97 MB)보다 큰 이유는 무엇인가요?</b></summary>

HyperOS 4부터 Xiaomi는 런처 일부를 **Rust/Flutter** 엔진으로 이전했습니다. `HyperOSLauncher.apk`에는 AOT 컴파일된 네이티브 라이브러리(`libapp.so` + `libapp_launcher.so`, 약 61 MB)와 CN 테마/아이콘이 포함되며, ROM에 내장된 `hyperos.rustruntime.v5`를 사용합니다.
</details>

<details>
<summary><b>KernelSU / Magisk의 "업데이트" 버튼이 작동하나요?</b></summary>

네! 모든 릴리스에는 `update.json`(HOS4) 또는 `update-hos3.json`(HOS3)을 직접 가리키는 `updateJson`이 포함되어 있습니다. 새 런처 버전이 출시될 때마다 루트 관리자 내에서 **업데이트**를 누르기만 하면 됩니다.
</details>

<details>
<summary><b>오랜 대기 후 잠금 해제 시 바탕화면 로딩 스피너가 뜨는 이유는?</b></summary>

이는 **정상** 동작이 아닙니다. HyperOS 4(`com.miui.home` `8.01.*` Rust/Flutter)에서 `/data/system/theme/miui_mod_icons`에 남은 오래된 미서명 파일이 약 8시간마다 `ThemeReceiver-drm`(`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`)을 유발하여 잠금 해제 시 Flutter 엔진이 재시작됩니다. 이제 **POCOCNLauncher**가 설치, 부팅, **Action** / **WebUI**에서 자동으로 정리하고 보호합니다.
</details>

---

<details>
<summary>🔍 <b>키워드 및 태그 (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
