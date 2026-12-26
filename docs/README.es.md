<div align="center">

# 🚀 POCOCNLauncher — Launcher Oficial HyperOS CN para POCO

**Reemplaza el limitado POCO Launcher Global por el fluido y completo Launcher del Sistema HyperOS chino (`com.miui.home`) en HyperOS 3 y HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Leer en tu idioma (20 idiomas):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · **Español** · [Português](README.pt-BR.md) · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Launcher Xiaomi CN en HyperOS Global" width="640" />

</div>

---

## ✨ ¿Por qué necesitas POCOCNLauncher?

Si usas un smartphone **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, serie M8, etc.) con ROMs HyperOS Global, EEA o RU, sabrás que **POCO Launcher** (`com.mi.android.globallauncher`) está muy limitado en comparación con el **Launcher del Sistema HyperOS** insignia de Xiaomi (`com.miui.home`):

* 🐌 **Faltan animaciones insignia** — sin física fluida al abrir/cerrar aplicaciones, sin transiciones con desenfoque/cristal y con menos opciones de personalización.
* 📁 **Carpetas y diseño limitados** — sin carpetas ampliadas XXL, sin ajuste avanzado del tamaño de iconos y sin Recientes apilados (estilo iOS).
* 🎨 **Bordes en iconos globales** — feos marcos blancos o de colores alrededor de iconos de terceros en lugar de los iconos limpios de HyperOS chino.
* ⚠️ **La instalación manual de APK falla** — instalar `MiuiHome.apk` manualmente provoca fallos con `INSTALL_FAILED_CONFLICTING_PROVIDER`, falta de permisos `priv-app` o navegación por gestos (Recientes) rota.

**POCOCNLauncher** resuelve todo esto en **un solo clic** como un módulo root systemless limpio — **¡sin flashear ROMs y 100% reversible!**

---

## 🔥 Características principales

| Característica | POCO Launcher de fábrica | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Física al abrir y cerrar apps** | Básica | ✨ **Animaciones fluidas insignia de HyperOS** |
| **Recientes / Gestor de tareas** | Vertical / Básico | 📱 **Apilado (estilo iOS), Horizontal y Cuadrícula** |
| **Súper Carpetas (XXL / 2x2 / 3x3)** | ❌ Limitado | ✅ **Soporte completo** |
| **Iconos CN y tema predeterminado** | Bordes blancos | 🎨 **Iconos CN oficiales limpios (Sin bordes)** |
| **Navegación por gestos y overlay de Recientes** | De fábrica | ✅ **Auto-configurado (`ro.miui.product.home`)** |
| **Compatibilidad con gestores Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next y APatch** |
| **Actualizaciones del módulo en un toque** | — | 🔄 **Auto-actualización integrada con `updateJson`** |
| **Idioma del instalador** | — | 🌍 **Detecta automáticamente el idioma del sistema (20 idiomas)** |

---

## 📦 Versionado: HyperOS 3 vs HyperOS 4

HyperOS 3 y HyperOS 4 usan arquitecturas de launcher completamente distintas, por lo que **POCOCNLauncher** mantiene dos ramas de lanzamiento dedicadas usando la versión exacta del APK oficial del launcher:

| Rama | Formato de versión | Versión actual | Arquitectura | Sistema objetivo |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (usa runtime del sistema) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Compilación final estable de HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Actualizaciones automáticas inteligentes por rama:**
> * Instalar **`HOS4_*`** configura `update.json` — al pulsar **Actualizar** en KernelSU / Magisk / APatch solo descargará nuevas versiones de **HyperOS 4**.
> * Instalar **`HOS3_*`** configura `update-hos3.json` — al pulsar **Actualizar** te mantiene de forma segura en la rama **HyperOS 3**.

---

## 📥 Descarga e instalación

### 1. Descarga el ZIP adecuado para tu ROM
👉 Ve a [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) y descarga:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — para **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — para **HyperOS 3**

### 2. Flashea en tu gestor Root
* **Magisk / APatch:** Abre el gestor → **Módulos** → **Instalar desde almacenamiento** → selecciona el ZIP → **Reiniciar**.
* **KernelSU / KernelSU-Next:**
  1. *(Recomendado para KSU-Next)* Asegúrate de tener instalado un metamódulo como **Hybrid-Mount** (u OverlayFS) para que `/product/priv-app` se monte correctamente.
  2. Abre KernelSU → **Módulos** → **Instalar** → selecciona el ZIP → **Reiniciar**.
  3. En el primer arranque, el módulo establece automáticamente `com.miui.home` como tu rol `HOME` predeterminado y configura `umount_modules=false` para `com.miui.home` en KSU.

> ⚠️ **Nota para usuarios de Hybrid-Mount al actualizar:** Después de actualizar el módulo, ejecuta `sync; sync` antes de reiniciar (o reinicia dos veces) para asegurar que F2FS vacíe limpiamente todos los archivos APK montados.

### 3. Cómo desinstalar / Restaurar POCO Launcher
¿Quieres volver atrás? Simplemente **desactiva o elimina** `POCO CN Launcher` en Magisk / KernelSU / APatch y **reinicia**. Tu POCO Launcher original se restaurará de inmediato sin dejar ningún cambio residual.

---

<a id="multilingual-installer"></a>
## 🌍 Instalador multilingüe

Durante la instalación, `customize.sh` detecta automáticamente la configuración regional del sistema de tu teléfono (`persist.sys.locale` / `ro.product.locale`) e imprime todos los mensajes de estado, advertencias e instrucciones en tu idioma nativo (**20 idiomas**, con inglés como respaldo):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Apoya el proyecto

Detrás de cada lanzamiento hay docenas de horas de trabajo: extraer el firmware oficial de HyperOS 4/3 CN, adaptar el runtime de Rust/Flutter, probar la compatibilidad con Magisk/KernelSU/APatch y mantener 20 idiomas — **100% gratis y sin anuncios**.

> 💭 *Incluso una pequeña contribución no es solo una transferencia — es una señal de que las animaciones fluidas insignia alegran tu pantalla cada día, y la mejor motivación para lanzar nuevas actualizaciones de HyperOS más rápido.*

* 💳 **Tarjeta internacional (Mastercard):** `5324 1030 0026 8490` *(fuera de Rusia)*
* 💳 **Tarjeta rusa (МИР):** `2204 3206 8152 8073` *(Rusia)*
* 📱 **Dentro del módulo:** Toca **WebUI** en la tarjeta del módulo (antes de Actualizar) para abrir la **ventana de diagnóstico clara** (comprueba Hybrid-Mount, `com.miui.home`, rol HOME, `umount_modules`, Rust runtime y protección Theme DRM), y toca **`$`** en la tarjeta (o `DONATE.md` en WebUI) para la página de apoyo.
* 📄 **Detalles completos:** [DONATE.md](../DONATE.md) (los métodos de pago se sincronizan mediante [`donate.json`](../donate.json)).

---

## ❓ Preguntas frecuentes (FAQ)

<details>
<summary><b>¿Funcionará en POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

¡Sí! Está diseñado para dispositivos POCO con ROMs HyperOS 3 / HyperOS 4 Global, EEA, RU, ID, TR o TW. Oculta `MiLauncherGlobal` de forma systemless e inyecta `HyperOSLauncher` (`com.miui.home`) con los `privapp-permissions` adecuados y el overlay de Recientes.
</details>

<details>
<summary><b>¿Por qué HyperOS 4 pesa más (~157 MB) que HyperOS 3 (~97 MB)?</b></summary>

Desde HyperOS 4, Xiaomi migró parte del Launcher a **Rust/Flutter**. `HyperOSLauncher.apk` incluye binarios nativos AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) y recursos de tema/iconos CN de HyperOS 4, usando el `hyperos.rustruntime.v5` integrado en la ROM.
</details>

<details>
<summary><b>¿Funciona el botón "Actualizar" en KernelSU / Magisk?</b></summary>

¡Sí! Cada lanzamiento incluye `updateJson` apuntando directamente a `update.json` (HOS4) o `update-hos3.json` (HOS3). Solo toca **Actualizar** dentro de tu gestor root cada vez que se publique una nueva versión del launcher.
</details>

<details>
<summary><b>¿Por qué aparecía un spinner de carga al desbloquear tras varias horas en reposo?</b></summary>

Ese spinner **no** es normal. En HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), archivos antiguos sin firmar en `/data/system/theme/miui_mod_icons` activan cada ~8 horas `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), obligando a recargar el motor Flutter al desbloquear. **POCOCNLauncher** ahora lo limpia y protege automáticamente al instalar, en cada arranque y desde **Action** / **WebUI**, manteniendo los iconos CN en `/product/media/theme/miui_mod_icons/`.
</details>

---

<details>
<summary>🔍 <b>Palabras clave y etiquetas (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>