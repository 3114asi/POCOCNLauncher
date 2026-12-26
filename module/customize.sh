#!/system/bin/sh
# Universal installer for Magisk / KernelSU / KernelSU-Next / APatch.
# Supports 20 languages with automatic system locale detection and English fallback.

MY_ID=poco_cn_launcher
LEGACY_IDS="hosf7_mi_launcher poco_hyperos_launcher"

APP_APK=$MODPATH/system/product/priv-app/HyperOSLauncher/HyperOSLauncher.apk
PERM_XML=$MODPATH/system/product/etc/permissions/privapp-permissions-hosf7-miuihome.xml
OVERLAY_APK=$MODPATH/system/product/overlay/MiuiHomeRecentsOverlay/MiuiHomeRecentsOverlay.apk
XIAOMI_OVERLAY=/product/overlay/MiuiHomeLauncherResOverlay.apk
THEME=$MODPATH/system/product/media/theme
POCO_DIR=$MODPATH/system/product/priv-app/MiLauncherGlobal
POCO_PKG=com.mi.android.globallauncher
AOD_APK=$MODPATH/system/product/priv-app/MIUIAodCN/MIUIAodCN.apk
STOCK_AOD_DIR=$MODPATH/system/product/priv-app/MIUIAod
APPVAULT_APK=$MODPATH/system/product/priv-app/MIUIPersonalAssistant/MIUIPersonalAssistant.apk
GLOBAL_APPVAULT_DIR=$MODPATH/system/product/priv-app/MIUIGlobalMinusScreenWidget

prop() { sed -n "s/^$1=//p" "$MODPATH/module.prop" | head -n 1; }

detect_lang() {
  loc=$(getprop persist.sys.locale 2>/dev/null)
  [ -z "$loc" ] && loc=$(getprop ro.product.locale 2>/dev/null)
  [ -z "$loc" ] && loc=$(getprop persist.sys.language 2>/dev/null)
  case "$loc" in
    zh-TW*|zh_TW*|zh-HK*|zh_HK*|zh-Hant*|zh_Hant*) echo "zh_tw" ;;
    zh*|ZH*) echo "zh" ;;
    ru*|RU*) echo "ru" ;;
    es*|ES*) echo "es" ;;
    pt*|PT*) echo "pt" ;;
    id*|ID*|in*|IN*) echo "id" ;;
    tr*|TR*) echo "tr" ;;
    hi*|HI*) echo "hi" ;;
    ar*|AR*) echo "ar" ;;
    vi*|VI*) echo "vi" ;;
    th*|TH*) echo "th" ;;
    de*|DE*) echo "de" ;;
    fr*|FR*) echo "fr" ;;
    it*|IT*) echo "it" ;;
    pl*|PL*) echo "pl" ;;
    uk*|UK*) echo "uk" ;;
    ja*|JA*) echo "ja" ;;
    ko*|KO*) echo "ko" ;;
    fa*|FA*) echo "fa" ;;
    *) echo "en" ;;
  esac
}

SYS_LANG=$(detect_lang)

msg() {
  key="$1"
  a1="$2"
  a2="$3"
  case "$SYS_LANG:$key" in
    # --- Russian (ru) ---
    ru:installing) echo "- Установка POCOCNLauncher... Пожалуйста, подождите." ;;
    ru:hybrid_missing1) echo "! ВНИМАНИЕ: модуль Hybrid-Mount не установлен или отключён!" ;;
    ru:hybrid_missing2) echo "! Установите Hybrid-Mount для правильной работы модуля." ;;
    ru:mgr) echo "- Менеджер root: $a1" ;;
    ru:dev) echo "- Устройство: $a1, API $a2" ;;
    ru:ver) echo "- Версия модуля: $a1" ;;
    ru:launcher) echo "- Лаунчер: $a1" ;;
    ru:aod) echo "- AOD: $a1" ;;
    ru:av) echo "- Лента виджетов: $a1" ;;
    ru:rt_rust) echo "- Среда выполнения: Rust/Flutter (.rust_runtime)" ;;
    ru:rt_dex) echo "- Среда выполнения: Java/DEX (штатный фреймворк)" ;;
    ru:warn_sdk) echo "! Внимание: модуль собран для API $a1, на телефоне API $a2." ;;
    ru:err_apk) echo "! Ошибка: отсутствует HyperOSLauncher.apk" ;;
    ru:err_xml) echo "! Ошибка: отсутствует privapp-permissions XML" ;;
    ru:recents_stock) echo "- Жесты/Recents: штатный оверлей $a1" ;;
    ru:recents_fb) echo "- Жесты/Recents: встроенный fallback-оверлей" ;;
    ru:err_recents) echo "! Ошибка: нет $a1 и fallback-оверлея" ;;
    ru:err_conflict) echo "! Конфликт: активен модуль '$a1'. Отключите его." ;;
    ru:theme_replace) echo "- Замена /product/media/theme (CN иконки и тема)." ;;
    ru:theme_hid) echo "  Скрыто файлов штатной темы: $a1" ;;
    ru:theme_hint) echo "  После перезагрузки при необходимости примените тему по умолчанию." ;;
    ru:theme_drm_clean) echo "- Очищен устаревший /data/system/theme/miui_mod_icons (защита от перезагрузки рабочего стола)." ;;
    ru:err_whiteout) echo "! Ошибка: не удалось скрыть $a1" ;;
    ru:cn_aod) echo "- Включён CN AOD (MIUIAodCN)" ;;
    ru:cn_av) echo "- Включена CN Лента виджетов" ;;
    ru:hybrid_warn) echo "! Hybrid-Mount: выполните 'sync; sync' и перезагрузитесь дважды." ;;
    ru:done1) echo "- Готово! После перезагрузки заработает CN HyperOS Launcher." ;;
    ru:done2) echo "  Отключите или удалите модуль для возврата POCO Launcher." ;;

    # --- Simplified Chinese (zh) ---
    zh:installing) echo "- 正在安装 POCOCNLauncher... 请稍候。" ;;
    zh:hybrid_missing1) echo "! 警告: 未安装或未启用 Hybrid-Mount 模块！" ;;
    zh:hybrid_missing2) echo "! 请安装 Hybrid-Mount 以确保模块正常工作。" ;;
    zh:mgr) echo "- Root 管理器: $a1" ;;
    zh:dev) echo "- 设备: $a1, API $a2" ;;
    zh:ver) echo "- 模块版本: $a1" ;;
    zh:launcher) echo "- 桌面版本: $a1" ;;
    zh:aod) echo "- 息屏显示: $a1" ;;
    zh:av) echo "- 负一屏: $a1" ;;
    zh:rt_rust) echo "- 运行时: Rust/Flutter (.rust_runtime)" ;;
    zh:rt_dex) echo "- 运行时: Java/DEX" ;;
    zh:warn_sdk) echo "! 警告: 模块目标 API 为 $a1，当前为 API $a2。" ;;
    zh:err_apk) echo "! 错误: 缺少 HyperOSLauncher.apk" ;;
    zh:err_xml) echo "! 错误: 缺少 privapp 权限白名单" ;;
    zh:recents_stock) echo "- 手势/最近任务: 使用系统 $a1" ;;
    zh:recents_fb) echo "- 手势/最近任务: 使用内置覆盖层" ;;
    zh:err_recents) echo "! 错误: 缺少 $a1 与备用覆盖层" ;;
    zh:err_conflict) echo "! 冲突: 检测到桌面模块 '$a1'，请先禁用。" ;;
    zh:theme_replace) echo "- 替换 /product/media/theme (国行图标与默认主题)。" ;;
    zh:theme_hid) echo "  已隐藏 $a1 个系统主题文件。" ;;
    zh:theme_hint) echo "  重启后如需刷新图标，请重新应用默认主题。" ;;
    zh:theme_drm_clean) echo "- 已清理旧的 /data/system/theme/miui_mod_icons（防止 8 小时桌面重载）。" ;;
    zh:err_whiteout) echo "! 错误: 无法隐藏 $a1" ;;
    zh:cn_aod) echo "- 已启用国行息屏显示" ;;
    zh:cn_av) echo "- 已启用国行负一屏" ;;
    zh:hybrid_warn) echo "! 提示 (Hybrid-Mount): 请执行 'sync; sync' 后重启两次。" ;;
    zh:done1) echo "- 完成！重启后将启用澎湃 OS 国行桌面。" ;;
    zh:done2) echo "  禁用或卸载模块并重启即可恢复 POCO 桌面。" ;;

    # --- Traditional Chinese (zh_tw) ---
    zh_tw:installing) echo "- 正在安裝 POCOCNLauncher... 請稍候。" ;;
    zh_tw:hybrid_missing1) echo "! 警告: 未安裝或未啟用 Hybrid-Mount 模組！" ;;
    zh_tw:hybrid_missing2) echo "! 請安裝 Hybrid-Mount 以確保模組正常運作。" ;;
    zh_tw:mgr) echo "- Root 管理器: $a1" ;;
    zh_tw:dev) echo "- 裝置: $a1, API $a2" ;;
    zh_tw:ver) echo "- 模組版本: $a1" ;;
    zh_tw:launcher) echo "- 桌面版本: $a1" ;;
    zh_tw:aod) echo "- 息屏顯示: $a1" ;;
    zh_tw:av) echo "- 負一屏: $a1" ;;
    zh_tw:rt_rust) echo "- 執行環境: Rust/Flutter (.rust_runtime)" ;;
    zh_tw:rt_dex) echo "- 執行環境: Java/DEX" ;;
    zh_tw:warn_sdk) echo "! 警告: 模組目標 API 為 $a1，目前系統為 API $a2。" ;;
    zh_tw:err_apk) echo "! 錯誤: 缺少 HyperOSLauncher.apk" ;;
    zh_tw:err_xml) echo "! 錯誤: 缺少 privapp 權限白名單" ;;
    zh_tw:recents_stock) echo "- 手勢/最近任務: 使用系統 $a1" ;;
    zh_tw:recents_fb) echo "- 手勢/最近任務: 使用內建覆蓋層" ;;
    zh_tw:err_recents) echo "! 錯誤: 缺少 $a1 與備用覆蓋層" ;;
    zh_tw:err_conflict) echo "! 衝突: 偵測到桌面模組 '$a1'，請先停用。" ;;
    zh_tw:theme_replace) echo "- 替換 /product/media/theme (陸版圖示與預設主題)。" ;;
    zh_tw:theme_hid) echo "  已隱藏 $a1 個系統主題檔案。" ;;
    zh_tw:theme_hint) echo "  重啟後如需重新整理圖示，請重新套用預設主題。" ;;
    zh_tw:theme_drm_clean) echo "- 已清理舊的 /data/system/theme/miui_mod_icons（防止 8 小時桌面重載）。" ;;
    zh_tw:err_whiteout) echo "! 錯誤: 無法隱藏 $a1" ;;
    zh_tw:cn_aod) echo "- 已啟用陸版息屏顯示" ;;
    zh_tw:cn_av) echo "- 已啟用陸版負一屏" ;;
    zh_tw:hybrid_warn) echo "! 提示 (Hybrid-Mount): 請執行 'sync; sync' 後重啟兩次。" ;;
    zh_tw:done1) echo "- 完成！重啟後將啟用澎湃 OS 陸版桌面。" ;;
    zh_tw:done2) echo "  停用或移除模組並重啟即可恢復 POCO 桌面。" ;;

    # --- Spanish (es) ---
    es:installing) echo "- Instalando POCOCNLauncher... Por favor, espera." ;;
    es:hybrid_missing1) echo "! AVISO: ¡El módulo Hybrid-Mount no está instalado o está desactivado!" ;;
    es:hybrid_missing2) echo "! Instala Hybrid-Mount para que el módulo funcione correctamente." ;;
    es:mgr) echo "- Gestor root: $a1" ;;
    es:dev) echo "- Dispositivo: $a1, API $a2" ;;
    es:ver) echo "- Versión del módulo: $a1" ;;
    es:launcher) echo "- Launcher: $a1" ;;
    es:aod) echo "- AOD: $a1" ;;
    es:av) echo "- App Vault: $a1" ;;
    es:rt_rust) echo "- Entorno: Rust/Flutter (.rust_runtime)" ;;
    es:rt_dex) echo "- Entorno: Java/DEX" ;;
    es:warn_sdk) echo "! Aviso: módulo para API $a1, tu ROM es API $a2." ;;
    es:err_apk) echo "! Error: falta HyperOSLauncher.apk" ;;
    es:err_xml) echo "! Error: falta XML de permisos privapp" ;;
    es:recents_stock) echo "- Gestos/Recientes: usando $a1 del sistema" ;;
    es:recents_fb) echo "- Gestos/Recientes: usando overlay integrado" ;;
    es:err_recents) echo "! Error: falta $a1 y el overlay alternativo" ;;
    es:err_conflict) echo "! Conflicto: módulo '$a1' activo. Desactívalo primero." ;;
    es:theme_replace) echo "- Reemplazando /product/media/theme (iconos CN)." ;;
    es:theme_hid) echo "  Ocultados $a1 archivos del tema original." ;;
    es:theme_hint) echo "  Tras reiniciar, reaplica el tema predeterminado si hace falta." ;;
    es:theme_drm_clean) echo "- Limpiado /data/system/theme/miui_mod_icons antiguo (evita recarga del escritorio cada 8h)." ;;
    es:err_whiteout) echo "! Error: no se pudo ocultar $a1" ;;
    es:cn_aod) echo "- CN AOD activado" ;;
    es:cn_av) echo "- CN App Vault activado" ;;
    es:hybrid_warn) echo "! Hybrid-Mount: ejecuta 'sync; sync' y reinicia dos veces." ;;
    es:done1) echo "- ¡Listo! Tras reiniciar se activará CN HyperOS Launcher." ;;
    es:done2) echo "  Desactiva o elimina el módulo para restaurar POCO Launcher." ;;

    # --- Portuguese (pt) ---
    pt:installing) echo "- Instalando POCOCNLauncher... Aguarde." ;;
    pt:hybrid_missing1) echo "! AVISO: O módulo Hybrid-Mount não está instalado ou está desativado!" ;;
    pt:hybrid_missing2) echo "! Instale o Hybrid-Mount para o funcionamento correto do módulo." ;;
    pt:mgr) echo "- Gerenciador root: $a1" ;;
    pt:dev) echo "- Dispositivo: $a1, API $a2" ;;
    pt:ver) echo "- Versão do módulo: $a1" ;;
    pt:launcher) echo "- Launcher: $a1" ;;
    pt:aod) echo "- AOD: $a1" ;;
    pt:av) echo "- App Vault: $a1" ;;
    pt:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    pt:rt_dex) echo "- Runtime: Java/DEX" ;;
    pt:warn_sdk) echo "! Aviso: módulo para API $a1, sistema é API $a2." ;;
    pt:err_apk) echo "! Erro: HyperOSLauncher.apk ausente" ;;
    pt:err_xml) echo "! Erro: XML privapp ausente" ;;
    pt:recents_stock) echo "- Recentes/Gestos: usando $a1 do sistema" ;;
    pt:recents_fb) echo "- Recentes/Gestos: usando overlay interno" ;;
    pt:err_recents) echo "! Erro: falta $a1 e overlay alternativo" ;;
    pt:err_conflict) echo "! Conflito: módulo '$a1' ativo. Desative-o primeiro." ;;
    pt:theme_replace) echo "- Substituindo /product/media/theme (ícones CN)." ;;
    pt:theme_hid) echo "  $a1 arquivos de tema ocultados." ;;
    pt:theme_hint) echo "  Após reiniciar, reaplique o tema padrão se necessário." ;;
    pt:theme_drm_clean) echo "- Removido /data/system/theme/miui_mod_icons antigo (evita recarga da tela inicial a cada 8h)." ;;
    pt:err_whiteout) echo "! Erro: não foi possível ocultar $a1" ;;
    pt:cn_aod) echo "- CN AOD ativado" ;;
    pt:cn_av) echo "- CN App Vault ativado" ;;
    pt:hybrid_warn) echo "! Hybrid-Mount: execute 'sync; sync' e reinicie duas vezes." ;;
    pt:done1) echo "- Concluído! Após reiniciar, o CN HyperOS Launcher será ativado." ;;
    pt:done2) echo "  Desative ou remova o módulo para restaurar o POCO Launcher." ;;

    # --- Indonesian (id) ---
    id:installing) echo "- Memasang POCOCNLauncher... Mohon tunggu." ;;
    id:hybrid_missing1) echo "! PERINGATAN: Modul Hybrid-Mount belum terpasang atau dinonaktifkan!" ;;
    id:hybrid_missing2) echo "! Pasang Hybrid-Mount agar modul bekerja dengan benar." ;;
    id:mgr) echo "- Manajer root: $a1" ;;
    id:dev) echo "- Perangkat: $a1, API $a2" ;;
    id:ver) echo "- Versi modul: $a1" ;;
    id:launcher) echo "- Launcher: $a1" ;;
    id:aod) echo "- AOD: $a1" ;;
    id:av) echo "- App Vault: $a1" ;;
    id:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    id:rt_dex) echo "- Runtime: Java/DEX" ;;
    id:warn_sdk) echo "! Peringatan: modul API $a1, perangkat API $a2." ;;
    id:err_apk) echo "! Galat: HyperOSLauncher.apk tidak ditemukan" ;;
    id:err_xml) echo "! Galat: XML izin privapp tidak ditemukan" ;;
    id:recents_stock) echo "- Gestur/Recents: memakai $a1 bawaan" ;;
    id:recents_fb) echo "- Gestur/Recents: memakai overlay cadangan" ;;
    id:err_recents) echo "! Galat: $a1 dan overlay cadangan tidak ada" ;;
    id:err_conflict) echo "! Konflik: modul '$a1' aktif. Nonaktifkan dulu." ;;
    id:theme_replace) echo "- Mengganti /product/media/theme (ikon CN)." ;;
    id:theme_hid) echo "  Menyembunyikan $a1 file tema bawaan." ;;
    id:theme_hint) echo "  Setelah reboot, terapkan ulang tema Default jika perlu." ;;
    id:theme_drm_clean) echo "- Membersihkan /data/system/theme/miui_mod_icons lama (mencegah muat ulang layar tiap 8 jam)." ;;
    id:err_whiteout) echo "! Galat: gagal menyembunyikan $a1" ;;
    id:cn_aod) echo "- CN AOD diaktifkan" ;;
    id:cn_av) echo "- CN App Vault diaktifkan" ;;
    id:hybrid_warn) echo "! Hybrid-Mount: jalankan 'sync; sync' dan reboot dua kali." ;;
    id:done1) echo "- Selesai! Setelah reboot, CN HyperOS Launcher akan aktif." ;;
    id:done2) echo "  Nonaktifkan atau hapus modul untuk kembali ke POCO Launcher." ;;

    # --- Turkish (tr) ---
    tr:installing) echo "- POCOCNLauncher yükleniyor... Lütfen bekleyin." ;;
    tr:hybrid_missing1) echo "! UYARI: Hybrid-Mount modülü yüklü değil veya devre dışı!" ;;
    tr:hybrid_missing2) echo "! Modülün düzgün çalışması için Hybrid-Mount yükleyin." ;;
    tr:mgr) echo "- Root yöneticisi: $a1" ;;
    tr:dev) echo "- Cihaz: $a1, API $a2" ;;
    tr:ver) echo "- Modül sürümü: $a1" ;;
    tr:launcher) echo "- Başlatıcı: $a1" ;;
    tr:aod) echo "- AOD: $a1" ;;
    tr:av) echo "- App Vault: $a1" ;;
    tr:rt_rust) echo "- Çalışma zamanı: Rust/Flutter (.rust_runtime)" ;;
    tr:rt_dex) echo "- Çalışma zamanı: Java/DEX" ;;
    tr:warn_sdk) echo "! Uyarı: modül API $a1, cihaz API $a2." ;;
    tr:err_apk) echo "! Hata: HyperOSLauncher.apk eksik" ;;
    tr:err_xml) echo "! Hata: privapp izin dosyası eksik" ;;
    tr:recents_stock) echo "- Hareketler: sistem $a1 kullanılıyor" ;;
    tr:recents_fb) echo "- Hareketler: dahili yedek katman kullanılıyor" ;;
    tr:err_recents) echo "! Hata: $a1 ve yedek katman bulunamadı" ;;
    tr:err_conflict) echo "! Çakışma: '$a1' modülü aktif. Önce devre dışı bırakın." ;;
    tr:theme_replace) echo "- /product/media/theme değiştiriliyor (CN simgeler)." ;;
    tr:theme_hid) echo "  $a1 stok tema dosyası gizlendi." ;;
    tr:theme_hint) echo "  Yeniden başlattıktan sonra gerekirse Varsayılan temayı uygulayın." ;;
    tr:theme_drm_clean) echo "- Eski /data/system/theme/miui_mod_icons temizlendi (8 saatlik masaüstü yenilemesini önler)." ;;
    tr:err_whiteout) echo "! Hata: $a1 gizlenemedi" ;;
    tr:cn_aod) echo "- CN AOD etkinleştirildi" ;;
    tr:cn_av) echo "- CN App Vault etkinleştirildi" ;;
    tr:hybrid_warn) echo "! Hybrid-Mount: 'sync; sync' yapıp iki kez yeniden başlatın." ;;
    tr:done1) echo "- Tamamlandı! Yeniden başlatınca CN HyperOS Launcher aktif olacak." ;;
    tr:done2) echo "  POCO Launcher'a dönmek için modülü devre dışı bırakın veya kaldırın." ;;

    # --- Hindi (hi) ---
    hi:installing) echo "- POCOCNLauncher इंस्टॉल हो रहा है... कृपया प्रतीक्षा करें।" ;;
    hi:hybrid_missing1) echo "! चेतावनी: Hybrid-Mount मॉड्यूल इंस्टॉल नहीं है या अक्षम है!" ;;
    hi:hybrid_missing2) echo "! मॉड्यूल के सही काम करने के लिए Hybrid-Mount इंस्टॉल करें।" ;;
    hi:mgr) echo "- रूट मैनेजर: $a1" ;;
    hi:dev) echo "- डिवाइस: $a1, API $a2" ;;
    hi:ver) echo "- मॉड्यूल संस्करण: $a1" ;;
    hi:launcher) echo "- लॉन्चर: $a1" ;;
    hi:aod) echo "- AOD: $a1" ;;
    hi:av) echo "- App Vault: $a1" ;;
    hi:rt_rust) echo "- रनटाइम: Rust/Flutter (.rust_runtime)" ;;
    hi:rt_dex) echo "- रनटाइम: Java/DEX" ;;
    hi:warn_sdk) echo "! चेतावनी: मॉड्यूल API $a1 के लिए है, डिवाइस API $a2 है।" ;;
    hi:err_apk) echo "! त्रुटि: HyperOSLauncher.apk गायब है" ;;
    hi:err_xml) echo "! त्रुटि: privapp अनुमति फ़ाइल गायब है" ;;
    hi:recents_stock) echo "- रीसेंट्स/जेस्चर: सिस्टम $a1 उपयोग हो रहा है" ;;
    hi:recents_fb) echo "- रीसेंट्स/जेस्चर: फ़ॉलबैक ओवरले उपयोग हो रहा है" ;;
    hi:err_recents) echo "! त्रुटि: $a1 और फ़ॉलबैक ओवरले नहीं मिला" ;;
    hi:err_conflict) echo "! टकराव: '$a1' मॉड्यूल सक्रिय है। पहले उसे अक्षम करें।" ;;
    hi:theme_replace) echo "- /product/media/theme बदला जा रहा है (CN आइकन)।" ;;
    hi:theme_hid) echo "  $a1 स्टॉक थीम फ़ाइलें छिपाई गईं।" ;;
    hi:theme_hint) echo "  रीबूट के बाद आवश्यकतानुसार डिफ़ॉल्ट थीम लागू करें।" ;;
    hi:theme_drm_clean) echo "- पुराना /data/system/theme/miui_mod_icons हटाया गया (8 घंटे के डेस्कटॉप रीलोड को रोकता है)।" ;;
    hi:err_whiteout) echo "! त्रुटि: $a1 को छिपाया नहीं जा सका" ;;
    hi:cn_aod) echo "- CN AOD सक्षम किया गया" ;;
    hi:cn_av) echo "- CN App Vault सक्षम किया गया" ;;
    hi:hybrid_warn) echo "! Hybrid-Mount: 'sync; sync' चलाएं और दो बार रीबूट करें।" ;;
    hi:done1) echo "- पूर्ण! रीबूट के बाद CN HyperOS Launcher सक्रिय हो जाएगा।" ;;
    hi:done2) echo "  POCO Launcher वापस लाने के लिए मॉड्यूल हटाएं और रीबूट करें।" ;;

    # --- Arabic (ar) ---
    ar:installing) echo "- جارٍ تثبيت POCOCNLauncher... يرجى الانتظار." ;;
    ar:hybrid_missing1) echo "! تحذير: وحدة Hybrid-Mount غير مثبتة أو معطلة!" ;;
    ar:hybrid_missing2) echo "! ثبّت Hybrid-Mount لكي تعمل الوحدة بشكل صحيح." ;;
    ar:mgr) echo "- مدير الروت: $a1" ;;
    ar:dev) echo "- الجهاز: $a1, API $a2" ;;
    ar:ver) echo "- إصدار الوحدة: $a1" ;;
    ar:launcher) echo "- المشغل: $a1" ;;
    ar:aod) echo "- الشاشة الدائمة: $a1" ;;
    ar:av) echo "- App Vault: $a1" ;;
    ar:rt_rust) echo "- بيئة التشغيل: Rust/Flutter (.rust_runtime)" ;;
    ar:rt_dex) echo "- بيئة التشغيل: Java/DEX" ;;
    ar:warn_sdk) echo "! تحذير: الوحدة مخصصة لـ API $a1، جهازك API $a2." ;;
    ar:err_apk) echo "! خطأ: ملف HyperOSLauncher.apk مفقود" ;;
    ar:err_xml) echo "! خطأ: ملف أذونات privapp مفقود" ;;
    ar:recents_stock) echo "- الإيماءات: استخدام $a1 للنظام" ;;
    ar:recents_fb) echo "- الإيماءات: استخدام الطبقة الاحتياطية" ;;
    ar:err_recents) echo "! خطأ: $a1 غير موجود ولا توجد طبقة احتياطية" ;;
    ar:err_conflict) echo "! تعارض: الوحدة '$a1' نشطة. قم بتعطيلها أولاً." ;;
    ar:theme_replace) echo "- استبدال /product/media/theme (أيقونات CN)." ;;
    ar:theme_hid) echo "  تم إخفاء $a1 ملف سمة أصلية." ;;
    ar:theme_hint) echo "  بعد إعادة التشغيل، أعد تطبيق السمة الافتراضية إذا لزم الأمر." ;;
    ar:theme_drm_clean) echo "- تم تنظيف /data/system/theme/miui_mod_icons القديم (يمنع إعادة تحميل سطح المكتب كل 8 ساعات)." ;;
    ar:err_whiteout) echo "! خطأ: تعذر إخفاء $a1" ;;
    ar:cn_aod) echo "- تم تفعيل CN AOD" ;;
    ar:cn_av) echo "- تم تفعيل CN App Vault" ;;
    ar:hybrid_warn) echo "! Hybrid-Mount: نفّذ 'sync; sync' وأعد التشغيل مرتين." ;;
    ar:done1) echo "- تم! بعد إعادة التشغيل سيعمل CN HyperOS Launcher." ;;
    ar:done2) echo "  عطّل أو احذف الوحدة وأعد التشغيل لاستعادة POCO Launcher." ;;

    # --- Vietnamese (vi) ---
    vi:installing) echo "- Đang cài đặt POCOCNLauncher... Vui lòng đợi." ;;
    vi:hybrid_missing1) echo "! CẢNH BÁO: Mô-đun Hybrid-Mount chưa được cài đặt hoặc đã tắt!" ;;
    vi:hybrid_missing2) echo "! Hãy cài Hybrid-Mount để mô-đun hoạt động đúng cách." ;;
    vi:mgr) echo "- Trình quản lý root: $a1" ;;
    vi:dev) echo "- Thiết bị: $a1, API $a2" ;;
    vi:ver) echo "- Phiên bản mô-đun: $a1" ;;
    vi:launcher) echo "- Trình khởi chạy: $a1" ;;
    vi:aod) echo "- AOD: $a1" ;;
    vi:av) echo "- App Vault: $a1" ;;
    vi:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    vi:rt_dex) echo "- Runtime: Java/DEX" ;;
    vi:warn_sdk) echo "! Cảnh báo: mô-đun cho API $a1, máy dùng API $a2." ;;
    vi:err_apk) echo "! Lỗi: thiếu HyperOSLauncher.apk" ;;
    vi:err_xml) echo "! Lỗi: thiếu XML quyền privapp" ;;
    vi:recents_stock) echo "- Cử chỉ/Đa nhiệm: dùng $a1 của hệ thống" ;;
    vi:recents_fb) echo "- Cử chỉ/Đa nhiệm: dùng overlay dự phòng" ;;
    vi:err_recents) echo "! Lỗi: thiếu $a1 và overlay dự phòng" ;;
    vi:err_conflict) echo "! Xung đột: mô-đun '$a1' đang bật. Hãy tắt trước." ;;
    vi:theme_replace) echo "- Thay thế /product/media/theme (biểu tượng CN)." ;;
    vi:theme_hid) echo "  Đã ẩn $a1 tệp chủ đề gốc." ;;
    vi:theme_hint) echo "  Sau khi khởi động lại, áp dụng lại chủ đề Mặc định nếu cần." ;;
    vi:theme_drm_clean) echo "- Đã dọn /data/system/theme/miui_mod_icons cũ (ngăn tải lại màn hình chính mỗi 8 giờ)." ;;
    vi:err_whiteout) echo "! Lỗi: không thể ẩn $a1" ;;
    vi:cn_aod) echo "- Đã bật CN AOD" ;;
    vi:cn_av) echo "- Đã bật CN App Vault" ;;
    vi:hybrid_warn) echo "! Hybrid-Mount: chạy 'sync; sync' và khởi động lại 2 lần." ;;
    vi:done1) echo "- Hoàn tất! Sau khi khởi động lại, CN HyperOS Launcher sẽ hoạt động." ;;
    vi:done2) echo "  Tắt hoặc gỡ mô-đun và khởi động lại để về POCO Launcher." ;;

    # --- Thai (th) ---
    th:installing) echo "- กำลังติดตั้ง POCOCNLauncher... โปรดรอสักครู่" ;;
    th:hybrid_missing1) echo "! คำเตือน: ยังไม่ได้ติดตั้งหรือปิดใช้งานโมดูล Hybrid-Mount!" ;;
    th:hybrid_missing2) echo "! โปรดติดตั้ง Hybrid-Mount เพื่อให้โมดูลทำงานได้อย่างถูกต้อง" ;;
    th:mgr) echo "- ตัวจัดการ Root: $a1" ;;
    th:dev) echo "- อุปกรณ์: $a1, API $a2" ;;
    th:ver) echo "- เวอร์ชันโมดูล: $a1" ;;
    th:launcher) echo "- ตัวเรียกใช้งาน: $a1" ;;
    th:aod) echo "- AOD: $a1" ;;
    th:av) echo "- App Vault: $a1" ;;
    th:rt_rust) echo "- รันไทม์: Rust/Flutter (.rust_runtime)" ;;
    th:rt_dex) echo "- รันไทม์: Java/DEX" ;;
    th:warn_sdk) echo "! คำเตือน: โมดูลสำหรับ API $a1, เครื่องใช้ API $a2" ;;
    th:err_apk) echo "! ข้อผิดพลาด: ไม่พบ HyperOSLauncher.apk" ;;
    th:err_xml) echo "! ข้อผิดพลาด: ไม่พบไฟล์สิทธิ์ privapp" ;;
    th:recents_stock) echo "- ท่าทาง/ล่าสุด: ใช้ $a1 ของระบบ" ;;
    th:recents_fb) echo "- ท่าทาง/ล่าสุด: ใช้โอเวอร์เลย์สำรอง" ;;
    th:err_recents) echo "! ข้อผิดพลาด: ไม่พบ $a1 และโอเวอร์เลย์สำรอง" ;;
    th:err_conflict) echo "! ขัดแย้ง: โมดูล '$a1' กำลังทำงานอยู่ โปรดปิดก่อน" ;;
    th:theme_replace) echo "- กำลังแทนที่ /product/media/theme (ไอคอน CN)" ;;
    th:theme_hid) echo "  ซ่อนไฟล์ธีมเดิมแล้ว $a1 ไฟล์" ;;
    th:theme_hint) echo "  หลังรีบูต หากจำเป็นให้ใช้ธีมเริ่มต้นอีกครั้ง" ;;
    th:theme_drm_clean) echo "- ล้าง /data/system/theme/miui_mod_icons เก่าแล้ว (ป้องกันหน้าจอโฮมโหลดใหม่ทุก 8 ชม.)" ;;
    th:err_whiteout) echo "! ข้อผิดพลาด: ไม่สามารถซ่อน $a1" ;;
    th:cn_aod) echo "- เปิดใช้งาน CN AOD แล้ว" ;;
    th:cn_av) echo "- เปิดใช้งาน CN App Vault แล้ว" ;;
    th:hybrid_warn) echo "! Hybrid-Mount: รัน 'sync; sync' แล้วรีบูต 2 ครั้ง" ;;
    th:done1) echo "- เสร็จสิ้น! หลังรีบูต CN HyperOS Launcher จะเริ่มทำงาน" ;;
    th:done2) echo "  ปิดหรือลบโมดูลแล้วรีบูตเพื่อกลับไปใช้ POCO Launcher" ;;

    # --- German (de) ---
    de:installing) echo "- Installiere POCOCNLauncher... Bitte warten." ;;
    de:hybrid_missing1) echo "! WARNUNG: Hybrid-Mount-Modul ist nicht installiert oder deaktiviert!" ;;
    de:hybrid_missing2) echo "! Installiere Hybrid-Mount für eine einwandfreie Funktion." ;;
    de:mgr) echo "- Root-Manager: $a1" ;;
    de:dev) echo "- Gerät: $a1, API $a2" ;;
    de:ver) echo "- Modulversion: $a1" ;;
    de:launcher) echo "- Launcher: $a1" ;;
    de:aod) echo "- AOD: $a1" ;;
    de:av) echo "- App Vault: $a1" ;;
    de:rt_rust) echo "- Laufzeit: Rust/Flutter (.rust_runtime)" ;;
    de:rt_dex) echo "- Laufzeit: Java/DEX" ;;
    de:warn_sdk) echo "! Warnung: Modul für API $a1, Gerät nutzt API $a2." ;;
    de:err_apk) echo "! Fehler: HyperOSLauncher.apk fehlt" ;;
    de:err_xml) echo "! Fehler: privapp-Berechtigungs-XML fehlt" ;;
    de:recents_stock) echo "- Gesten/Recents: System-$a1 aktiv" ;;
    de:recents_fb) echo "- Gesten/Recents: Fallback-Overlay aktiv" ;;
    de:err_recents) echo "! Fehler: $a1 und Fallback-Overlay fehlen" ;;
    de:err_conflict) echo "! Konflikt: Modul '$a1' aktiv. Bitte zuerst deaktivieren." ;;
    de:theme_replace) echo "- Ersetze /product/media/theme (CN-Icons)." ;;
    de:theme_hid) echo "  $a1 Standard-Theme-Dateien ausgeblendet." ;;
    de:theme_hint) echo "  Nach Neustart ggf. Standard-Design erneut anwenden." ;;
    de:theme_drm_clean) echo "- Altes /data/system/theme/miui_mod_icons bereinigt (verhindert 8h-Launcher-Neuladen)." ;;
    de:err_whiteout) echo "! Fehler: $a1 konnte nicht ausgeblendet werden" ;;
    de:cn_aod) echo "- CN AOD aktiviert" ;;
    de:cn_av) echo "- CN App Vault aktiviert" ;;
    de:hybrid_warn) echo "! Hybrid-Mount: 'sync; sync' ausführen und zweimal neu starten." ;;
    de:done1) echo "- Fertig! Nach Neustart ist CN HyperOS Launcher aktiv." ;;
    de:done2) echo "  Modul deaktivieren/entfernen für POCO Launcher." ;;

    # --- French (fr) ---
    fr:installing) echo "- Installation de POCOCNLauncher... Veuillez patienter." ;;
    fr:hybrid_missing1) echo "! ATTENTION : Le module Hybrid-Mount est absent ou désactivé !" ;;
    fr:hybrid_missing2) echo "! Installez Hybrid-Mount pour le bon fonctionnement du module." ;;
    fr:mgr) echo "- Gestionnaire root : $a1" ;;
    fr:dev) echo "- Appareil : $a1, API $a2" ;;
    fr:ver) echo "- Version du module : $a1" ;;
    fr:launcher) echo "- Lanceur : $a1" ;;
    fr:aod) echo "- AOD : $a1" ;;
    fr:av) echo "- App Vault : $a1" ;;
    fr:rt_rust) echo "- Runtime : Rust/Flutter (.rust_runtime)" ;;
    fr:rt_dex) echo "- Runtime : Java/DEX" ;;
    fr:warn_sdk) echo "! Attention : module pour API $a1, appareil sous API $a2." ;;
    fr:err_apk) echo "! Erreur : HyperOSLauncher.apk manquant" ;;
    fr:err_xml) echo "! Erreur : XML de permissions privapp manquant" ;;
    fr:recents_stock) echo "- Gestes/Récents : $a1 système utilisé" ;;
    fr:recents_fb) echo "- Gestes/Récents : overlay intégré utilisé" ;;
    fr:err_recents) echo "! Erreur : $a1 et overlay de secours manquants" ;;
    fr:err_conflict) echo "! Conflit : le module '$a1' est actif. Désactivez-le d'abord." ;;
    fr:theme_replace) echo "- Remplacement de /product/media/theme (icônes CN)." ;;
    fr:theme_hid) echo "  $a1 fichiers du thème d'origine masqués." ;;
    fr:theme_hint) echo "  Après redémarrage, réappliquez le thème par défaut si besoin." ;;
    fr:theme_drm_clean) echo "- Ancien /data/system/theme/miui_mod_icons nettoyé (empêche le rechargement toutes les 8h)." ;;
    fr:err_whiteout) echo "! Erreur : impossible de masquer $a1" ;;
    fr:cn_aod) echo "- CN AOD activé" ;;
    fr:cn_av) echo "- CN App Vault activé" ;;
    fr:hybrid_warn) echo "! Hybrid-Mount : exécutez 'sync; sync' et redémarrez deux fois." ;;
    fr:done1) echo "- Terminé ! CN HyperOS Launcher sera actif après redémarrage." ;;
    fr:done2) echo "  Désactivez ou supprimez le module pour restaurer POCO Launcher." ;;

    # --- Italian (it) ---
    it:installing) echo "- Installazione di POCOCNLauncher... Attendere." ;;
    it:hybrid_missing1) echo "! ATTENZIONE: Il modulo Hybrid-Mount non è installato o è disattivato!" ;;
    it:hybrid_missing2) echo "! Installa Hybrid-Mount per il corretto funzionamento del modulo." ;;
    it:mgr) echo "- Gestore root: $a1" ;;
    it:dev) echo "- Dispositivo: $a1, API $a2" ;;
    it:ver) echo "- Versione modulo: $a1" ;;
    it:launcher) echo "- Launcher: $a1" ;;
    it:aod) echo "- AOD: $a1" ;;
    it:av) echo "- App Vault: $a1" ;;
    it:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    it:rt_dex) echo "- Runtime: Java/DEX" ;;
    it:warn_sdk) echo "! Avviso: modulo per API $a1, dispositivo su API $a2." ;;
    it:err_apk) echo "! Errore: HyperOSLauncher.apk mancante" ;;
    it:err_xml) echo "! Errore: XML permessi privapp mancante" ;;
    it:recents_stock) echo "- Gesti/Recenti: uso di $a1 di sistema" ;;
    it:recents_fb) echo "- Gesti/Recenti: uso overlay integrato" ;;
    it:err_recents) echo "! Errore: $a1 e overlay di riserva mancanti" ;;
    it:err_conflict) echo "! Conflitto: modulo '$a1' attivo. Disattivalo prima." ;;
    it:theme_replace) echo "- Sostituzione /product/media/theme (icone CN)." ;;
    it:theme_hid) echo "  Nascosti $a1 file del tema stock." ;;
    it:theme_hint) echo "  Dopo il riavvio, riapplica il tema Predefinito se necessario." ;;
    it:theme_drm_clean) echo "- Pulito /data/system/theme/miui_mod_icons obsoleto (evita il ricaricamento ogni 8h)." ;;
    it:err_whiteout) echo "! Errore: impossibile nascondere $a1" ;;
    it:cn_aod) echo "- CN AOD attivato" ;;
    it:cn_av) echo "- CN App Vault attivato" ;;
    it:hybrid_warn) echo "! Hybrid-Mount: esegui 'sync; sync' e riavvia due volte." ;;
    it:done1) echo "- Fatto! Dopo il riavvio sarà attivo CN HyperOS Launcher." ;;
    it:done2) echo "  Disattiva o rimuovi il modulo per ripristinare POCO Launcher." ;;

    # --- Polish (pl) ---
    pl:installing) echo "- Instalowanie POCOCNLauncher... Proszę czekać." ;;
    pl:hybrid_missing1) echo "! UWAGA: Moduł Hybrid-Mount nie jest zainstalowany lub jest wyłączony!" ;;
    pl:hybrid_missing2) echo "! Zainstaluj Hybrid-Mount, aby moduł działał prawidłowo." ;;
    pl:mgr) echo "- Menedżer root: $a1" ;;
    pl:dev) echo "- Urządzenie: $a1, API $a2" ;;
    pl:ver) echo "- Wersja modułu: $a1" ;;
    pl:launcher) echo "- Launcher: $a1" ;;
    pl:aod) echo "- AOD: $a1" ;;
    pl:av) echo "- App Vault: $a1" ;;
    pl:rt_rust) echo "- Środowisko: Rust/Flutter (.rust_runtime)" ;;
    pl:rt_dex) echo "- Środowisko: Java/DEX" ;;
    pl:warn_sdk) echo "! Uwaga: moduł dla API $a1, telefon ma API $a2." ;;
    pl:err_apk) echo "! Błąd: brak pliku HyperOSLauncher.apk" ;;
    pl:err_xml) echo "! Błąd: brak pliku XML uprawnień privapp" ;;
    pl:recents_stock) echo "- Gesty/Ostatnie: użyto systemowego $a1" ;;
    pl:recents_fb) echo "- Gesty/Ostatnie: użyto wbudowanej nakładki" ;;
    pl:err_recents) echo "! Błąd: brak $a1 i nakładki zapasowej" ;;
    pl:err_conflict) echo "! Konflikt: aktywny moduł '$a1'. Wyłącz go najpierw." ;;
    pl:theme_replace) echo "- Podmiana /product/media/theme (ikony CN)." ;;
    pl:theme_hid) echo "  Ukryto $a1 plików motywu." ;;
    pl:theme_hint) echo "  Po restarcie zastosuj ponownie motyw domyślny w razie potrzeby." ;;
    pl:theme_drm_clean) echo "- Wyczyszczono stary /data/system/theme/miui_mod_icons (zapobiega przeładowaniu pulpitu co 8h)." ;;
    pl:err_whiteout) echo "! Błąd: nie udało się ukryć $a1" ;;
    pl:cn_aod) echo "- Włączono CN AOD" ;;
    pl:cn_av) echo "- Włączono CN App Vault" ;;
    pl:hybrid_warn) echo "! Hybrid-Mount: wykonaj 'sync; sync' i uruchom ponownie dwa razy." ;;
    pl:done1) echo "- Gotowe! Po restarcie uruchomi się CN HyperOS Launcher." ;;
    pl:done2) echo "  Wyłącz lub usuń moduł, aby przywrócić POCO Launcher." ;;

    # --- Ukrainian (uk) ---
    uk:installing) echo "- Встановлення POCOCNLauncher... Будь ласка, зачекайте." ;;
    uk:hybrid_missing1) echo "! УВАГА: модуль Hybrid-Mount не встановлено або вимкнено!" ;;
    uk:hybrid_missing2) echo "! Встановіть Hybrid-Mount для правильної роботи модуля." ;;
    uk:mgr) echo "- Менеджер root: $a1" ;;
    uk:dev) echo "- Пристрій: $a1, API $a2" ;;
    uk:ver) echo "- Версія модуля: $a1" ;;
    uk:launcher) echo "- Лаунчер: $a1" ;;
    uk:aod) echo "- AOD: $a1" ;;
    uk:av) echo "- Стрічка віджетів: $a1" ;;
    uk:rt_rust) echo "- Середовище: Rust/Flutter (.rust_runtime)" ;;
    uk:rt_dex) echo "- Середовище: Java/DEX" ;;
    uk:warn_sdk) echo "! Увага: модуль для API $a1, пристрій має API $a2." ;;
    uk:err_apk) echo "! Помилка: відсутній HyperOSLauncher.apk" ;;
    uk:err_xml) echo "! Помилка: відсутній privapp-permissions XML" ;;
    uk:recents_stock) echo "- Жести/Recents: штатний оверлей $a1" ;;
    uk:recents_fb) echo "- Жести/Recents: вбудований fallback-оверлей" ;;
    uk:err_recents) echo "! Помилка: відсутній $a1 та fallback-оверлей" ;;
    uk:err_conflict) echo "! Конфлікт: активний модуль '$a1'. Вимкніть його." ;;
    uk:theme_replace) echo "- Заміна /product/media/theme (CN іконки та тема)." ;;
    uk:theme_hid) echo "  Приховано файлів стандартної теми: $a1" ;;
    uk:theme_hint) echo "  Після перезавантаження за потреби застосуйте тему за замовчуванням." ;;
    uk:theme_drm_clean) echo "- Очищено застарілий /data/system/theme/miui_mod_icons (захист від перезавантаження робочого столу)." ;;
    uk:err_whiteout) echo "! Помилка: не вдалося приховати $a1" ;;
    uk:cn_aod) echo "- Увімкнено CN AOD" ;;
    uk:cn_av) echo "- Увімкнено CN Стрічку віджетів" ;;
    uk:hybrid_warn) echo "! Hybrid-Mount: виконайте 'sync; sync' та перезавантажтесь двічі." ;;
    uk:done1) echo "- Готово! Після перезавантаження запрацює CN HyperOS Launcher." ;;
    uk:done2) echo "  Вимкніть або видаліть модуль для повернення POCO Launcher." ;;

    # --- Japanese (ja) ---
    ja:installing) echo "- POCOCNLauncher をインストール中... お待ちください。" ;;
    ja:hybrid_missing1) echo "! 警告: Hybrid-Mount モジュールが未インストールまたは無効です！" ;;
    ja:hybrid_missing2) echo "! 正常に動作させるには Hybrid-Mount をインストールしてください。" ;;
    ja:mgr) echo "- Root マネージャー: $a1" ;;
    ja:dev) echo "- デバイス: $a1, API $a2" ;;
    ja:ver) echo "- モジュール版: $a1" ;;
    ja:launcher) echo "- ランチャー: $a1" ;;
    ja:aod) echo "- AOD: $a1" ;;
    ja:av) echo "- App Vault: $a1" ;;
    ja:rt_rust) echo "- ランタイム: Rust/Flutter (.rust_runtime)" ;;
    ja:rt_dex) echo "- ランタイム: Java/DEX" ;;
    ja:warn_sdk) echo "! 警告: モジュールは API $a1 向け、端末は API $a2 です。" ;;
    ja:err_apk) echo "! エラー: HyperOSLauncher.apk がありません" ;;
    ja:err_xml) echo "! エラー: privapp 権限 XML がありません" ;;
    ja:recents_stock) echo "- ジェスチャー: システムの $a1 を使用" ;;
    ja:recents_fb) echo "- ジェスチャー: 内蔵オーバーレイを使用" ;;
    ja:err_recents) echo "! エラー: $a1 と代替オーバーレイがありません" ;;
    ja:err_conflict) echo "! 競合: モジュール '$a1' が有効です。先に無効化してください。" ;;
    ja:theme_replace) echo "- /product/media/theme を置換中 (CN アイコン)。" ;;
    ja:theme_hid) echo "  標準テーマファイルを $a1 件非表示にしました。" ;;
    ja:theme_hint) echo "  再起動後、必要に応じてデフォルトテーマを再適用してください。" ;;
    ja:theme_drm_clean) echo "- 古い /data/system/theme/miui_mod_icons を削除しました（8時間ごとの再読み込みを防止）。" ;;
    ja:err_whiteout) echo "! エラー: $a1 を非表示にできませんでした" ;;
    ja:cn_aod) echo "- CN AOD を有効化" ;;
    ja:cn_av) echo "- CN App Vault を有効化" ;;
    ja:hybrid_warn) echo "! Hybrid-Mount: 'sync; sync' を実行し2回再起動してください。" ;;
    ja:done1) echo "- 完了！再起動後に CN HyperOS Launcher が有効になります。" ;;
    ja:done2) echo "  POCO Launcher に戻すにはモジュールを無効化/削除して再起動してください。" ;;

    # --- Korean (ko) ---
    ko:installing) echo "- POCOCNLauncher 설치 중... 잠시 기다려 주세요." ;;
    ko:hybrid_missing1) echo "! 경고: Hybrid-Mount 모듈이 설치되지 않았거나 비활성화됨!" ;;
    ko:hybrid_missing2) echo "! 정상 작동을 위해 Hybrid-Mount를 설치하세요." ;;
    ko:mgr) echo "- 루트 관리자: $a1" ;;
    ko:dev) echo "- 기기: $a1, API $a2" ;;
    ko:ver) echo "- 모듈 버전: $a1" ;;
    ko:launcher) echo "- 런처: $a1" ;;
    ko:aod) echo "- AOD: $a1" ;;
    ko:av) echo "- App Vault: $a1" ;;
    ko:rt_rust) echo "- 런타임: Rust/Flutter (.rust_runtime)" ;;
    ko:rt_dex) echo "- 런타임: Java/DEX" ;;
    ko:warn_sdk) echo "! 경고: 모듈 대상 API $a1, 기기 API $a2." ;;
    ko:err_apk) echo "! 오류: HyperOSLauncher.apk 없음" ;;
    ko:err_xml) echo "! 오류: privapp 권한 XML 없음" ;;
    ko:recents_stock) echo "- 제스처/최근 앱: 시스템 $a1 사용" ;;
    ko:recents_fb) echo "- 제스처/최근 앱: 내장 오버레이 사용" ;;
    ko:err_recents) echo "! 오류: $a1 및 대체 오버레이 없음" ;;
    ko:err_conflict) echo "! 충돌: '$a1' 모듈이 활성화되어 있습니다. 먼저 비활성화하세요." ;;
    ko:theme_replace) echo "- /product/media/theme 교체 중 (CN 아이콘)." ;;
    ko:theme_hid) echo "  기본 테마 파일 $a1개 숨김." ;;
    ko:theme_hint) echo "  재부팅 후 필요시 기본 테마를 다시 적용하세요." ;;
    ko:theme_drm_clean) echo "- 오래된 /data/system/theme/miui_mod_icons 정리됨 (8시간마다 바탕화면 새로고침 방지)." ;;
    ko:err_whiteout) echo "! 오류: $a1 숨기기 실패" ;;
    ko:cn_aod) echo "- CN AOD 활성화됨" ;;
    ko:cn_av) echo "- CN App Vault 활성화됨" ;;
    ko:hybrid_warn) echo "! Hybrid-Mount: 'sync; sync' 실행 후 두 번 재부팅하세요." ;;
    ko:done1) echo "- 완료! 재부팅 후 CN HyperOS Launcher가 활성화됩니다." ;;
    ko:done2) echo "  POCO Launcher로 복구하려면 모듈을 비활성화하거나 제거하세요." ;;

    # --- Persian (fa) ---
    fa:installing) echo "- در حال نصب POCOCNLauncher... لطفاً صبر کنید." ;;
    fa:hybrid_missing1) echo "! هشدار: ماژول Hybrid-Mount نصب نیست یا غیرفعال است!" ;;
    fa:hybrid_missing2) echo "! برای عملکرد صحیح ماژول، Hybrid-Mount را نصب کنید." ;;
    fa:mgr) echo "- مدیر روت: $a1" ;;
    fa:dev) echo "- دستگاه: $a1, API $a2" ;;
    fa:ver) echo "- نسخه ماژول: $a1" ;;
    fa:launcher) echo "- لانچر: $a1" ;;
    fa:aod) echo "- AOD: $a1" ;;
    fa:av) echo "- App Vault: $a1" ;;
    fa:rt_rust) echo "- زمان اجرا: Rust/Flutter (.rust_runtime)" ;;
    fa:rt_dex) echo "- زمان اجرا: Java/DEX" ;;
    fa:warn_sdk) echo "! هشدار: ماژول برای API $a1 و دستگاه API $a2 است." ;;
    fa:err_apk) echo "! خطا: HyperOSLauncher.apk یافت نشد" ;;
    fa:err_xml) echo "! خطا: فایل مجوز privapp یافت نشد" ;;
    fa:recents_stock) echo "- ژست‌ها: استفاده از $a1 سیستم" ;;
    fa:recents_fb) echo "- ژست‌ها: استفاده از لایه جایگزین" ;;
    fa:err_recents) echo "! خطا: $a1 و لایه جایگزین یافت نشد" ;;
    fa:err_conflict) echo "! تداخل: ماژول '$a1' فعال است. ابتدا غیرفعالش کنید." ;;
    fa:theme_replace) echo "- جایگزینی /product/media/theme (آیکون‌های CN)." ;;
    fa:theme_hid) echo "  $a1 فایل تم اصلی مخفی شد." ;;
    fa:theme_hint) echo "  پس از راه‌اندازی مجدد، در صورت نیاز تم پیش‌فرض را اعمال کنید." ;;
    fa:theme_drm_clean) echo "- مسیر قدیمی /data/system/theme/miui_mod_icons پاک‌سازی شد (جلوگیری از بارگذاری مجدد هر ۸ ساعت)." ;;
    fa:err_whiteout) echo "! خطا: مخفی‌سازی $a1 ناموفق بود" ;;
    fa:cn_aod) echo "- CN AOD فعال شد" ;;
    fa:cn_av) echo "- CN App Vault فعال شد" ;;
    fa:hybrid_warn) echo "! Hybrid-Mount: دستور 'sync; sync' را اجرا و دو بار ریبوت کنید." ;;
    fa:done1) echo "- انجام شد! پس از ریبوت CN HyperOS Launcher فعال می‌شود." ;;
    fa:done2) echo "  برای بازگشت به POCO Launcher ماژول را غیرفعال یا حذف کنید." ;;

    # --- English (Default fallback) ---
    *:installing) echo "- Installing POCOCNLauncher... Please wait." ;;
    *:hybrid_missing1) echo "! WARNING: Hybrid-Mount module is not installed or disabled!" ;;
    *:hybrid_missing2) echo "! Install Hybrid-Mount for this module to work properly." ;;
    *:mgr) echo "- Root manager: $a1" ;;
    *:dev) echo "- Device: $a1, API $a2" ;;
    *:ver) echo "- Module version: $a1" ;;
    *:launcher) echo "- Launcher: $a1" ;;
    *:aod) echo "- AOD: $a1" ;;
    *:av) echo "- App Vault: $a1" ;;
    *:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    *:rt_dex) echo "- Runtime: Java/DEX (stock framework)" ;;
    *:warn_sdk) echo "! Warning: module targets API $a1, device is running API $a2." ;;
    *:err_apk) echo "! Error: HyperOSLauncher.apk is missing from the zip" ;;
    *:err_xml) echo "! Error: privapp permission whitelist is missing from the zip" ;;
    *:recents_stock) echo "- Recents: Xiaomi's $a1 (ro.miui.product.home)" ;;
    *:recents_fb) echo "- Recents: built-in fallback overlay" ;;
    *:err_recents) echo "! Error: ROM has no $a1 and the zip lacks the fallback overlay" ;;
    *:err_conflict) echo "! Conflict: module '$a1' also replaces the launcher. Disable or remove it first." ;;
    *:theme_replace) echo "- Replacing /product/media/theme (CN icons, default theme, widgets)." ;;
    *:theme_hid) echo "  Hid $a1 stock theme file(s)." ;;
    *:theme_hint) echo "  After rebooting, re-apply Default in Theme Store if needed." ;;
    *:theme_drm_clean) echo "- Cleaned legacy /data/system/theme/miui_mod_icons (prevents 8h desktop reload spinner)." ;;
    *:err_whiteout) echo "! Error: couldn't hide $a1" ;;
    *:cn_aod) echo "- CN AOD enabled (MIUIAodCN, stock MIUIAod hidden)" ;;
    *:cn_av) echo "- CN App Vault enabled (MIUIGlobalMinusScreenWidget hidden)" ;;
    *:hybrid_warn) echo "! Update notice (Hybrid-Mount): run 'sync; sync', reboot, then 'sync; sync' and reboot again." ;;
    *:done1) echo "- Done! After reboot, POCO Launcher is hidden and CN HyperOS Launcher is active." ;;
    *:done2) echo "  Disable or remove this module and reboot to restore POCO Launcher." ;;
  esac
}

ui_print "$(msg installing)"

IS_KSU=0
IS_MAGISK=0
MGR_NAME="Magisk"
if [ -n "$KSU" ] || [ -n "$KERNELSU_VER" ]; then
  IS_KSU=1
  MGR_NAME="KernelSU${KSU_VER:+ ($KSU_VER)}"
elif [ -n "$APATCH" ]; then
  MGR_NAME="APatch${APATCH_VER:+ ($APATCH_VER)}"
elif [ -n "$MAGISK_VER" ]; then
  IS_MAGISK=1
  MGR_NAME="Magisk ($MAGISK_VER)"
else
  IS_MAGISK=1
fi

device=$(getprop ro.product.device)
ui_print "$(msg mgr "$MGR_NAME")"
ui_print "$(msg dev "$device" "$API")"
ui_print "$(msg ver "$(prop version)")"
ui_print "$(msg launcher "$(prop launcherVersionName)")"
aod_ver=$(prop aodVersionName)
[ -n "$aod_ver" ] && ui_print "$(msg aod "$aod_ver")"
av_ver=$(prop appVaultVersionName)
[ -n "$av_ver" ] && ui_print "$(msg av "$av_ver")"

if [ -f "$MODPATH/.rust_runtime" ]; then
  ui_print "$(msg rt_rust)"
else
  ui_print "$(msg rt_dex)"
fi

rom_sdk=$(prop romSdk)
if [ -n "$rom_sdk" ] && [ "$rom_sdk" != "$API" ]; then
  ui_print "$(msg warn_sdk "$rom_sdk" "$API")"
fi

[ -f "$APP_APK" ] || abort "$(msg err_apk)"
[ -f "$PERM_XML" ] || abort "$(msg err_xml)"

if [ -f "$XIAOMI_OVERLAY" ]; then
  rm -rf "${OVERLAY_APK%/*}"
  rmdir "$MODPATH/system/product/overlay" 2>/dev/null || true
  ui_print "$(msg recents_stock "${XIAOMI_OVERLAY##*/}")"
else
  [ -f "$OVERLAY_APK" ] || abort "$(msg err_recents "${XIAOMI_OVERLAY##*/}")"
  ui_print "$(msg recents_fb)"
fi

for dir in /data/adb/modules/*; do
  [ -d "$dir" ] || continue
  id=${dir##*/}
  [ "$id" = "$MY_ID" ] && continue
  case " $LEGACY_IDS " in
    *" $id "*)
      touch "$dir/remove" 2>/dev/null || true
      continue
      ;;
  esac
  [ -f "$dir/disable" ] || [ -f "$dir/remove" ] && continue
  for p in priv-app/MiLauncherGlobal priv-app/MiuiHome priv-app/HyperOSLauncher overlay/MiuiHomeLauncherResOverlay.apk; do
    if [ -e "$dir/system/product/$p" ] || [ -e "$dir/product/$p" ]; then
      abort "$(msg err_conflict "$id")"
    fi
  done
done

hide_dir() {
  target="$1"
  label="$2"
  mkdir -p "${target%/*}"
  if [ "$IS_KSU" -eq 1 ]; then
    mknod "$target" c 0 0 || abort "$(msg err_whiteout "$label")"
  else
    mkdir -p "$target" && touch "$target/.replace"
  fi
}

if [ -f "$THEME/.replace" ]; then
  ui_print "$(msg theme_replace)"
  if [ "$IS_KSU" -eq 1 ]; then
    list=$MODPATH/.theme_files
    : > "$list"
    (cd /product/media/theme 2>/dev/null && find . -type f) >> "$list"
    for prev_id in $MY_ID $LEGACY_IDS; do
      for old in "/data/adb/modules/$prev_id/product/media/theme" "/data/adb/modules/$prev_id/system/product/media/theme"; do
        [ -d "$old" ] && (cd "$old" && find . -type c) >> "$list"
      done
    done
    count=0
    sed 's#^\./##' "$list" | sort -u > "$list.sorted"
    while IFS= read -r rel; do
      [ -z "$rel" ] || [ "$rel" = ".replace" ] && continue
      [ -e "$THEME/$rel" ] && continue
      mkdir -p "$(dirname "$THEME/$rel")"
      mknod "$THEME/$rel" c 0 0 && count=$((count + 1))
    done < "$list.sorted"
    rm -f "$list" "$list.sorted"
    [ "$count" -gt 0 ] && ui_print "$(msg theme_hid "$count")"
  fi
  ui_print "$(msg theme_hint)"
  if [ -e /data/system/theme/miui_mod_icons ] || [ -e /data/system/theme/default ]; then
    rm -rf /data/system/theme/miui_mod_icons /data/system/theme/default 2>/dev/null || true
    rm -rf /data/system/theme_magic/customized_icons/* 2>/dev/null || true
    if [ -f /data/system/theme_magic/drm.log ] && grep -q 'miui_mod_icons' /data/system/theme_magic/drm.log 2>/dev/null; then
      : > /data/system/theme_magic/drm.log 2>/dev/null || true
    fi
    ui_print "$(msg theme_drm_clean)"
  fi
fi

hide_dir "$POCO_DIR" "MiLauncherGlobal"

if [ -f "$AOD_APK" ]; then
  hide_dir "$STOCK_AOD_DIR" "MIUIAod"
  ui_print "$(msg cn_aod)"
fi

if [ -f "$APPVAULT_APK" ]; then
  hide_dir "$GLOBAL_APPVAULT_DIR" "MIUIGlobalMinusScreenWidget"
  ui_print "$(msg cn_av)"
fi

chmod 0755 "$MODPATH/service.sh" "$MODPATH/action.sh" 2>/dev/null || true

for libdir in "$MODPATH/system/system_ext/lib64" "$MODPATH/system/product/lib64" "$MODPATH/system/lib64"; do
  if [ -d "$libdir" ]; then
    set_perm_recursive "$libdir" 0 0 0755 0644 u:object_r:system_lib_file:s0
  fi
done

rm -rf /data/system/package_cache/*/HyperOSLauncher* \
       /data/system/package_cache/*/MIUIAod* \
       /data/system/package_cache/*/MIUIPersonalAssistant* \
       /data/system/package_cache/*/MIUIGlobalMinusScreenWidget* 2>/dev/null || true
rm -f /data/adb/service.d/poco_hyperos_launcher_guard.sh
pm enable --user 0 "$POCO_PKG" >/dev/null 2>&1 || true

if [ "$IS_MAGISK" -eq 0 ]; then
  if [ -d "/data/adb/modules/$MY_ID" ] && [ -e /data/adb/modules/hybrid_mount ]; then
    ui_print "$(msg hybrid_warn)"
  fi

  META_OK=0
  for base in /data/adb/modules_update /data/adb/modules; do
    for d in "$base"/*; do
      [ -d "$d" ] || continue
      [ -f "$d/remove" ] || [ -f "$d/disable" ] && continue
      id=${d##*/}
      is_meta=0
      case "$id" in
        hybrid_mount|meta-overlayfs|meta_overlayfs|magic_mount_rs|mountify|nomount|NoMount) is_meta=1 ;;
      esac
      if [ "$is_meta" -eq 0 ] && [ -f "$d/module.prop" ] && grep -q '^metamodule=1$' "$d/module.prop" 2>/dev/null; then
        is_meta=1
      fi
      if [ "$is_meta" -eq 1 ]; then
        META_OK=1
        break 2
      fi
    done
  done
  if [ "$META_OK" -eq 0 ]; then
    ui_print "!"
    ui_print "$(msg hybrid_missing1)"
    ui_print "$(msg hybrid_missing2)"
    ui_print "!"
  fi
fi

ui_print "$(msg done1)"
ui_print "$(msg done2)"
