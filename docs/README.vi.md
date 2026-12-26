<div align="center">

# 🚀 POCOCNLauncher — Launcher HyperOS Nội Địa Chính Thức Cho POCO

**Thay thế POCO Launcher bản Quốc tế bị cắt giảm bằng Trình khởi chạy Hệ thống HyperOS Trung Quốc (`com.miui.home`) mượt mà và đầy đủ tính năng trên HyperOS 3 & HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Đọc bằng ngôn ngữ của bạn (20 Ngôn ngữ):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · **Tiếng Việt** · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Launcher Xiaomi Nội Địa trên HyperOS Quốc Tế" width="640" />

</div>

---

## ✨ Tại Sao Bạn Cần POCOCNLauncher?

Nếu bạn đang sử dụng điện thoại **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, dòng M8, v.v.) trên ROM HyperOS Global, EEA hoặc RU, hẳn bạn đã biết **POCO Launcher** (`com.mi.android.globallauncher`) bị cắt giảm rất nhiều so với **HyperOS System Launcher** (`com.miui.home`) cao cấp của Xiaomi:

* 🐌 **Thiếu hoạt ảnh flagship** — không có hiệu ứng vật lý đóng/mở ứng dụng mượt mà, không có chuyển cảnh làm mờ/kính và ít tùy chọn tùy biến hơn.
* 📁 **Thư mục & bố cục bị giới hạn** — không có thư mục phóng to XXL, không có chỉnh kích thước biểu tượng nâng cao và không có Đa nhiệm (Recents) dạng xếp chồng/kiểu iOS.
* 🎨 **Viền biểu tượng bản Quốc tế** — các khung viền trắng/màu xấu xí bao quanh biểu tượng bên thứ ba thay vì biểu tượng HyperOS Trung Quốc sạch sẽ.
* ⚠️ **Cài APK thủ công bị lỗi** — cài `MiuiHome.apk` thủ công sẽ bị văng với lỗi `INSTALL_FAILED_CONFLICTING_PROVIDER`, thiếu quyền `priv-app` hoặc hỏng điều hướng cử chỉ (Đa nhiệm).

**POCOCNLauncher** giải quyết tất cả những điều đó chỉ với **một cú chạm** dưới dạng module root systemless sạch sẽ — **không cần flash ROM và có thể hoàn tác 100%!**

---

## 🔥 Tính Năng Nổi Bật

| Tính năng | POCO Launcher Gốc | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Hiệu ứng vật lý đóng & mở ứng dụng** | Cơ bản | ✨ **Hoạt ảnh HyperOS Flagship mượt mà** |
| **Đa nhiệm / Trình quản lý tác vụ** | Dọc / Cơ bản | 📱 **Xếp chồng (kiểu iOS), Ngang & Lưới** |
| **Siêu thư mục (XXL / 2x2 / 3x3)** | ❌ Hạn chế | ✅ **Hỗ trợ đầy đủ** |
| **Biểu tượng CN & Giao diện mặc định** | Viền trắng | 🎨 **Biểu tượng CN chính thức sạch sẽ (Không viền)** |
| **Điều hướng cử chỉ & Lớp phủ Đa nhiệm** | Gốc | ✅ **Tự động cấu hình (`ro.miui.product.home`)** |
| **Hỗ trợ Trình quản lý Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next & APatch** |
| **Cập nhật Module một chạm** | — | 🔄 **Tích hợp tự động cập nhật `updateJson`** |
| **Ngôn ngữ Trình cài đặt** | — | 🌍 **Tự động nhận diện ngôn ngữ hệ thống (20 Ngôn ngữ)** |

---

## 📦 Phiên Bản: HyperOS 3 và HyperOS 4

HyperOS 3 và HyperOS 4 sử dụng kiến trúc launcher hoàn toàn khác nhau, vì vậy **POCOCNLauncher** duy trì hai nhánh phát hành riêng biệt dựa trên đúng phiên bản của APK launcher chính thức:

| Nhánh | Định dạng phiên bản | Bản phát hành hiện tại | Kiến trúc | Hệ thống mục tiêu |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (dùng runtime hệ thống) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Bản ổn định cuối cùng của HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Tự động cập nhật thông minh theo nhánh:**
> * Cài đặt **`HOS4_*`** sẽ cấu hình `update.json` — khi nhấn **Cập nhật (Update)** trong KernelSU / Magisk / APatch, máy sẽ chỉ tải các bản phát hành **HyperOS 4** mới hơn.
> * Cài đặt **`HOS3_*`** sẽ cấu hình `update-hos3.json` — khi nhấn **Cập nhật (Update)**, bạn sẽ luôn ở lại an toàn trên nhánh **HyperOS 3**!

---

## 📥 Tải Xuống & Cài Đặt

### 1. Tải đúng file ZIP cho ROM của bạn
👉 Truy cập [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) và tải về:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — dành cho **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — dành cho **HyperOS 3**

### 2. Flash trong Trình quản lý Root của bạn
* **Magisk / APatch:** Mở trình quản lý → **Mô-đun (Modules)** → **Cài đặt từ bộ nhớ** → chọn file ZIP → **Khởi động lại**.
* **KernelSU / KernelSU-Next:**
  1. *(Khuyên dùng cho KSU-Next)* Đảm bảo bạn đã cài đặt một metamodule như **Hybrid-Mount** (hoặc OverlayFS) để `/product/priv-app` được mount đúng cách.
  2. Mở KernelSU → **Mô-đun (Modules)** → **Cài đặt (Install)** → chọn file ZIP → **Khởi động lại**.
  3. Ở lần khởi động đầu tiên, module sẽ tự động đặt `com.miui.home` làm vai trò `HOME` mặc định và cấu hình `umount_modules=false` cho `com.miui.home` trong KSU!

> ⚠️ **Lưu ý cho người dùng Hybrid-Mount khi cập nhật:** Sau khi cập nhật module, hãy chạy lệnh `sync; sync` trước khi khởi động lại (hoặc khởi động lại 2 lần) để đảm bảo F2FS ghi xả sạch sẽ toàn bộ các file APK đã mount.

### 3. Cách gỡ cài đặt / Khôi phục POCO Launcher
Bạn muốn quay về như cũ? Chỉ cần **tắt hoặc gỡ** `POCO CN Launcher` trong Magisk / KernelSU / APatch rồi **khởi động lại**. POCO Launcher gốc của bạn sẽ được khôi phục ngay lập tức mà không để lại bất kỳ thay đổi dư thừa nào.

---

<a id="multilingual-installer"></a>
## 🌍 Trình Cài Đặt Đa Ngôn Ngữ

Trong quá trình cài đặt, `customize.sh` tự động phát hiện ngôn ngữ hệ thống của điện thoại (`persist.sys.locale` / `ro.product.locale`) và hiển thị toàn bộ thông báo trạng thái, cảnh báo và hướng dẫn bằng ngôn ngữ mẹ đẻ của bạn (**20 ngôn ngữ**, mặc định dự phòng là tiếng Anh):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Ủng Hộ Dự Án

Đằng sau mỗi bản phát hành là hàng chục giờ làm việc: trích xuất firmware HyperOS 4/3 CN chính thức, tùy biến runtime Rust/Flutter, kiểm tra tương thích với Magisk/KernelSU/APatch và duy trì 20 ngôn ngữ — **100% miễn phí và hoàn toàn không có quảng cáo**.

> 💭 *Ngay cả một đóng góp nhỏ cũng không chỉ là một lần chuyển khoản — đó là tín hiệu cho thấy những hoạt ảnh flagship mượt mà đang mang lại niềm vui trên màn hình của bạn mỗi ngày, và là động lực tuyệt vời nhất để chúng tôi phát hành các bản cập nhật HyperOS mới nhanh hơn.*

* 💳 **Thẻ Quốc tế (Mastercard):** `5324 1030 0026 8490` *(ngoài nước Nga)*
* 💳 **Thẻ Nga (МИР):** `2204 3206 8152 8073` *(trong nước Nga)*
* 📱 **Ngay trong Module:** Nhấn **WebUI** trên thẻ module (trước nút Cập nhật) để mở **cửa sổ chẩn đoán sáng** (kiểm tra Hybrid-Mount, `com.miui.home`, vai trò HOME, `umount_modules`, Rust runtime và bảo vệ Theme DRM), và nhấn **`$`** trên thẻ module (hoặc `DONATE.md` trong WebUI) để mở trang ủng hộ.
* 📄 **Chi tiết đầy đủ:** [DONATE.md](../DONATE.md) (các phương thức thanh toán được đồng bộ qua [`donate.json`](../donate.json)).

---

## ❓ Câu Hỏi Thường Gặp (FAQ)

<details>
<summary><b>Module có hoạt động trên POCO F9 / F8 / F7 / F6 / X8 Pro / M8 không?</b></summary>

Có! Module được thiết kế cho các thiết bị POCO chạy ROM HyperOS 3 / HyperOS 4 bản Global, EEA, RU, ID, TR hoặc TW. Module sẽ ẩn `MiLauncherGlobal` theo cơ chế systemless và đưa `HyperOSLauncher` (`com.miui.home`) vào kèm đầy đủ `privapp-permissions` và lớp phủ Đa nhiệm (Recents).
</details>

<details>
<summary><b>Tại sao bản HyperOS 4 (~157 MB) lại nặng hơn HyperOS 3 (~97 MB)?</b></summary>

Từ HyperOS 4, Xiaomi chuyển một phần Launcher sang **Rust/Flutter**. `HyperOSLauncher.apk` chứa thư viện native AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) cùng tài nguyên chủ đề/biểu tượng CN HyperOS 4, và dùng `hyperos.rustruntime.v5` có sẵn của ROM.
</details>

<details>
<summary><b>Nút "Cập nhật (Update)" trong KernelSU / Magisk có hoạt động không?</b></summary>

Có! Mỗi bản phát hành đều đi kèm `updateJson` trỏ trực tiếp tới `update.json` (HOS4) hoặc `update-hos3.json` (HOS3). Bạn chỉ cần nhấn **Cập nhật (Update)** trong trình quản lý root mỗi khi có phiên bản launcher mới.
</details>

<details>
<summary><b>Tại sao thỉnh thoảng hiện vòng xoay tải lại màn hình chính khi mở khóa sau nhiều giờ?</b></summary>

Đó **không** phải hành vi bình thường. Trên HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), các tệp cũ không chữ ký trong `/data/system/theme/miui_mod_icons` kích hoạt kiểm tra `ThemeReceiver-drm` mỗi ~8 giờ (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), buộc Flutter tải lại khi mở khóa. **POCOCNLauncher** nay tự động dọn dẹp khi cài, mỗi lần khởi động và qua **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Từ Khóa & Thẻ (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>
