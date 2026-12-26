<div align="center">

# 🚀 POCOCNLauncher — Launcher Oficial HyperOS CN para POCO

**Substitua o limitado POCO Launcher Global pelo fluido e completo Launcher do Sistema HyperOS chinês (`com.miui.home`) no HyperOS 3 e HyperOS 4.**

[![HyperOS](https://img.shields.io/badge/HyperOS-3%20%26%204-blue?style=for-the-badge&logo=xiaomi)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Root](https://img.shields.io/badge/Magisk%20%7C%20KernelSU%20%7C%20APatch-Universal-green?style=for-the-badge&logo=android)](https://github.com/3114asi/POCOCNLauncher/releases)
[![Auto Update](https://img.shields.io/badge/OTA%20Update-updateJson%20Enabled-orange?style=for-the-badge)](https://github.com/3114asi/POCOCNLauncher)
[![Languages](https://img.shields.io/badge/Installer-20%20Languages-purple?style=for-the-badge)](#multilingual-installer)
[![Donate](https://img.shields.io/badge/Support-Donate-ff69b4?style=for-the-badge)](../DONATE.md)

🌐 **Leia no seu idioma (20 idiomas):**
[English](../README.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [Español](README.es.md) · **Português** · [Bahasa Indonesia](README.id.md) · [Türkçe](README.tr.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Tiếng Việt](README.vi.md) · [ไทย](README.th.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Italiano](README.it.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [فارسی](README.fa.md)

<br/>

<img src="../assets/poster.png" alt="POCOCNLauncher — Launcher Xiaomi CN no HyperOS Global" width="640" />

</div>

---

## ✨ Por que você precisa do POCOCNLauncher?

Se você usa um smartphone **POCO** (POCO F9 / F9 Pro / F9 Ultra, F8 / F8 Pro / F8 Ultra, F7, F6, X8 / X8 Pro, X7, série M8, etc.) com ROMs HyperOS Global, EEA ou RU, sabe que o **POCO Launcher** (`com.mi.android.globallauncher`) é muito limitado em comparação ao **Launcher do Sistema HyperOS** topo de linha da Xiaomi (`com.miui.home`):

* 🐌 **Faltam animações de topo de linha** — sem física fluida de abertura/fechamento de apps, sem transições com desfoque/vidro e menos opções de personalização.
* 📁 **Pastas e layout limitados** — sem pastas ampliadas XXL, sem ajuste avançado de tamanho de ícones e sem Recentes empilhados (estilo iOS).
* 🎨 **Bordas nos ícones globais** — molduras brancas/coloridas feias ao redor de ícones de terceiros em vez dos ícones limpos do HyperOS chinês.
* ⚠️ **Instalações manuais de APK falham** — instalar o `MiuiHome.apk` manualmente trava com `INSTALL_FAILED_CONFLICTING_PROVIDER`, falta de permissões `priv-app` ou navegação por gestos (Recentes) quebrada.

O **POCOCNLauncher** resolve tudo isso em **um clique** como um módulo root systemless limpo — **sem precisar flashear ROMs e 100% reversível!**

---

## 🔥 Recursos Principais

| Recurso | POCO Launcher Original | 🚀 **POCOCNLauncher** |
| :--- | :---: | :---: |
| **Física de Abertura e Fechamento de Apps** | Básica | ✨ **Animações Fluidas Topo de Linha do HyperOS** |
| **Recentes / Gerenciador de Tarefas** | Vertical / Básico | 📱 **Empilhado (estilo iOS), Horizontal e Grade** |
| **Super Pastas (XXL / 2x2 / 3x3)** | ❌ Limitado | ✅ **Suporte Completo** |
| **Ícones CN e Tema Padrão** | Bordas brancas | 🎨 **Ícones CN Oficiais Limpos (Sem Bordas)** |
| **Navegação por Gestos e Overlay de Recentes** | Original | ✅ **Configurado Automaticamente (`ro.miui.product.home`)** |
| **Suporte a Gerenciadores Root** | — | 🛡️ **Magisk, KernelSU, KSU-Next e APatch** |
| **Atualizações do Módulo em Um Toque** | — | 🔄 **Auto-atualização Integrada via `updateJson`** |
| **Idioma do Instalador** | — | 🌍 **Detecta o Idioma do Sistema Automaticamente (20 Idiomas)** |

---

## 📦 Versionamento: HyperOS 3 vs HyperOS 4

O HyperOS 3 e o HyperOS 4 usam arquiteturas de launcher completamente diferentes, portanto o **POCOCNLauncher** mantém dois ramos de lançamento dedicados usando a versão exata do APK oficial do launcher:

| Ramo | Formato da Versão | Versão Atual | Arquitetura | Sistema Alvo |
| :--- | :--- | :--- | :--- | :--- |
| **HyperOS 4** | `HOS4_<launcher_ver>` | **`HOS4_8.01.03.1383-r2`** | **Rust / Flutter** (usa runtime do sistema) | Android 17 / HyperOS 4 Global, EEA, RU |
| **HyperOS 3** | `HOS3_<launcher_ver>` | **`HOS3_7.50.06.2593-r2`** | **Java / DEX** (Compilação final estável do HOS3) | Android 15–16 / HyperOS 3 Global, EEA, RU |

> 🔄 **Atualizações Automáticas Inteligentes por Ramo:**
> * Instalar **`HOS4_*`** configura o `update.json` — tocar em **Atualizar** no KernelSU / Magisk / APatch buscará apenas versões mais recentes do **HyperOS 4**.
> * Instalar **`HOS3_*`** configura o `update-hos3.json` — tocar em **Atualizar** mantém você com segurança no ramo **HyperOS 3**!

---

## 📥 Download e Instalação

### 1. Baixe o ZIP correto para a sua ROM
👉 Acesse [**GitHub Releases**](https://github.com/3114asi/POCOCNLauncher/releases) e baixe:
* `POCOCNLauncher-HOS4_8.01.03.1383-r2.zip` — para **HyperOS 4**
* `POCOCNLauncher-HOS3_7.50.06.2593-r2.zip` — para **HyperOS 3**

### 2. Instale no seu Gerenciador Root
* **Magisk / APatch:** Abra o gerenciador → **Módulos** → **Instalar a partir do armazenamento** → selecione o ZIP → **Reiniciar**.
* **KernelSU / KernelSU-Next:**
  1. *(Recomendado para KSU-Next)* Certifique-se de que um metamódulo como **Hybrid-Mount** (ou OverlayFS) esteja instalado para que `/product/priv-app` seja montado corretamente.
  2. Abra o KernelSU → **Módulos** → **Instalar** → selecione o ZIP → **Reiniciar**.
  3. Na primeira inicialização, o módulo define automaticamente `com.miui.home` como sua função `HOME` padrão e configura `umount_modules=false` para `com.miui.home` no KSU!

> ⚠️ **Nota para usuários de Hybrid-Mount ao atualizar:** Após atualizar o módulo, execute `sync; sync` antes de reiniciar (ou reinicie duas vezes) para garantir que o F2FS grave todos os arquivos APK montados de forma limpa.

### 3. Como Desinstalar / Restaurar o POCO Launcher
Quer voltar? Basta **desativar ou remover** `POCO CN Launcher` no Magisk / KernelSU / APatch e **reiniciar**. Seu POCO Launcher original será restaurado imediatamente, sem nenhuma alteração residual.

---

<a id="multilingual-installer"></a>
## 🌍 Instalador Multilíngue

Durante a instalação, o `customize.sh` detecta automaticamente a localidade do sistema do seu telefone (`persist.sys.locale` / `ro.product.locale`) e exibe todas as mensagens de status, avisos e instruções no seu idioma nativo (**20 idiomas**, com inglês como fallback):
`en` · `ru` · `zh-CN` · `zh-TW` · `es` · `pt` · `id` · `tr` · `hi` · `ar` · `vi` · `th` · `de` · `fr` · `it` · `pl` · `uk` · `ja` · `ko` · `fa`

---

## 💖 Apoie o Projeto

Por trás de cada lançamento há dezenas de horas de trabalho: extrair firmwares oficiais do HyperOS 4/3 CN, adaptar o runtime Rust/Flutter, testar a compatibilidade com Magisk/KernelSU/APatch e manter 20 idiomas — **100% gratuito e sem anúncios**.

> 💭 *Mesmo uma pequena contribuição não é apenas uma transferência — é um sinal de que animações fluidas de topo de linha trazem alegria à sua tela todos os dias, e a melhor motivação para lançar novas atualizações do HyperOS mais rápido.*

* 💳 **Cartão Internacional (Mastercard):** `5324 1030 0026 8490` *(fora da Rússia)*
* 💳 **Cartão Russo (МИР):** `2204 3206 8152 8073` *(Rússia)*
* 📱 **Dentro do módulo:** Toque em **WebUI** no cartão do módulo (antes de Atualizar) para abrir o **diagnóstico em tema claro** (Hybrid-Mount, `com.miui.home`, função HOME, `umount_modules`, Rust runtime e proteção Theme DRM), e toque em **`$`** no cartão (ou `DONATE.md` no WebUI) para a página de apoio.
* 📄 **Detalhes Completos:** [DONATE.md](../DONATE.md) (os métodos de pagamento são sincronizados via [`donate.json`](../donate.json)).

---

## ❓ Perguntas Frequentes (FAQ)

<details>
<summary><b>Isso funciona no POCO F9 / F8 / F7 / F6 / X8 Pro / M8?</b></summary>

Sim! Ele foi projetado para dispositivos POCO rodando ROMs HyperOS 3 / HyperOS 4 Global, EEA, RU, ID, TR ou TW. Ele oculta o `MiLauncherGlobal` de forma systemless e injeta o `HyperOSLauncher` (`com.miui.home`) com as `privapp-permissions` adequadas e o overlay de Recentes.
</details>

<details>
<summary><b>Por que o HyperOS 4 é maior (~157 MB) que o HyperOS 3 (~97 MB)?</b></summary>

A partir do HyperOS 4, a Xiaomi migrou parte do Launcher para **Rust/Flutter**. O `HyperOSLauncher.apk` inclui binários nativos AOT (`libapp.so` + `libapp_launcher.so`, ~61 MB) e recursos de tema/ícones CN do HyperOS 4, usando o `hyperos.rustruntime.v5` nativo da ROM.
</details>

<details>
<summary><b>O botão "Atualizar" no KernelSU / Magisk funciona?</b></summary>

Sim! Cada lançamento inclui `updateJson` apontando diretamente para `update.json` (HOS4) ou `update-hos3.json` (HOS3). Basta tocar em **Atualizar** no seu gerenciador root sempre que uma nova versão do launcher for lançada.
</details>

<details>
<summary><b>Por que um spinner de carregamento aparecia ao desbloquear após horas parado?</b></summary>

Esse spinner **não** é normal. No HyperOS 4 (`com.miui.home` `8.01.*` Rust/Flutter), arquivos antigos não assinados em `/data/system/theme/miui_mod_icons` disparam a cada ~8 horas o `ThemeReceiver-drm` (`DRM_ERROR_ASSET_NOT_MATCH` → `CONFIG_THEME_CHANGED`), forçando o motor Flutter a recarregar no próximo desbloqueio. O **POCOCNLauncher** agora limpa e protege automaticamente na instalação, a cada boot e via **Action** / **WebUI**.
</details>

---

<details>
<summary>🔍 <b>Palavras-chave e Tags (SEO)</b></summary>

`POCO CN Launcher`, `POCOCNLauncher`, `HyperOS CN Launcher for POCO`, `MiuiHome for POCO`, `HyperOS 4 Launcher Magisk Module`, `HyperOS 3 Launcher KernelSU Module`, `Replace POCO Launcher with HyperOS Launcher`, `POCO F9 CN Launcher`, `POCO F8 CN Launcher`, `POCO F7 CN Launcher`, `POCO X8 Pro CN Launcher`, `POCO M8 HyperOS Launcher`, `com.miui.home`, `MiLauncherGlobal`, `Stacked Recents POCO`, `HyperOS Smooth Animations`, `KernelSU Next`, `APatch`, `Magisk`.

</details>