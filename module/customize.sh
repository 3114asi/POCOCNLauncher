#!/system/bin/sh
# Universal installer for Magisk / KernelSU / KernelSU-Next / APatch.
# MODPATH, API, KSU, APATCH, MAGISK_VER, ui_print and abort are provided by the manager.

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
    ru*|RU*) echo "ru" ;;
    zh*|ZH*) echo "zh" ;;
    es*|ES*) echo "es" ;;
    pt*|PT*) echo "pt" ;;
    id*|ID*|in*|IN*) echo "id" ;;
    tr*|TR*) echo "tr" ;;
    *) echo "en" ;;
  esac
}

SYS_LANG=$(detect_lang)

# Localized messages: msg <key> [arg1] [arg2]
msg() {
  key="$1"
  a1="$2"
  a2="$3"
  case "$SYS_LANG:$key" in
    # --- Russian ---
    ru:mgr) echo "- Менеджер root: $a1" ;;
    ru:dev) echo "- Устройство: $a1, API $a2" ;;
    ru:ver) echo "- Версия модуля: $a1" ;;
    ru:launcher) echo "- Лаунчер: $a1" ;;
    ru:aod) echo "- AOD: $a1" ;;
    ru:av) echo "- Лента виджетов: $a1" ;;
    ru:rt_rust) echo "- Среда выполнения: Rust/Flutter (.rust_runtime)" ;;
    ru:rt_dex) echo "- Среда выполнения: Java/DEX (штатный фреймворк)" ;;
    ru:warn_sdk) echo "! Внимание: модуль собран для API $a1, на телефоне API $a2." ;;
    ru:err_apk) echo "! Ошибка: в архиве отсутствует HyperOSLauncher.apk" ;;
    ru:err_xml) echo "! Ошибка: в архиве отсутствует privapp-permissions XML" ;;
    ru:recents_stock) echo "- Жесты/Recents: штатный оверлей $a1 (ro.miui.product.home)" ;;
    ru:recents_fb) echo "- Жесты/Recents: встроенный fallback-оверлей" ;;
    ru:err_recents) echo "! Ошибка: в прошивке нет $a1 и в архиве нет fallback-оверлея" ;;
    ru:err_conflict) echo "! Конфликт: активен другой модуль лаунчера '$a1'. Отключите или удалите его." ;;
    ru:theme_replace) echo "- Замена /product/media/theme (CN иконки, тема по умолчанию, виджеты)." ;;
    ru:theme_hid) echo "  Скрыто стандартных файлов темы: $a1" ;;
    ru:theme_hint) echo "  После перезагрузки при необходимости примените тему по умолчанию в «Темах»." ;;
    ru:err_whiteout) echo "! Ошибка: не удалось скрыть $a1" ;;
    ru:cn_aod) echo "- Включён CN AOD (MIUIAodCN, штатный MIUIAod скрыт)" ;;
    ru:cn_av) echo "- Включена CN Лента виджетов (Global App Vault скрыт)" ;;
    ru:hybrid_warn) echo "! Важно (Hybrid-Mount): выполните 'sync; sync', перезагрузитесь, затем ещё раз 'sync; sync' и перезагрузку." ;;
    ru:done1) echo "- Готово! После перезагрузки POCO Launcher будет скрыт, заработает CN HyperOS Launcher." ;;
    ru:done2) echo "  Чтобы вернуть POCO Launcher, отключите или удалите модуль и перезагрузитесь." ;;

    # --- Chinese (Simplified) ---
    zh:mgr) echo "- Root 管理器: $a1" ;;
    zh:dev) echo "- 设备: $a1, API $a2" ;;
    zh:ver) echo "- 模块版本: $a1" ;;
    zh:launcher) echo "- 桌面版本: $a1" ;;
    zh:aod) echo "- 息屏显示: $a1" ;;
    zh:av) echo "- 负一屏: $a1" ;;
    zh:rt_rust) echo "- 运行时: Rust/Flutter (.rust_runtime)" ;;
    zh:rt_dex) echo "- 运行时: Java/DEX (系统框架)" ;;
    zh:warn_sdk) echo "! 警告: 模块目标 API 为 $a1，当前系统 API 为 $a2。" ;;
    zh:err_apk) echo "! 错误: 压缩包内缺少 HyperOSLauncher.apk" ;;
    zh:err_xml) echo "! 错误: 压缩包内缺少 privapp 权限白名单" ;;
    zh:recents_stock) echo "- 手势/最近任务: 使用系统自带 $a1" ;;
    zh:recents_fb) echo "- 手势/最近任务: 使用模块内置兼容覆盖层" ;;
    zh:err_recents) echo "! 错误: 系统缺少 $a1 且压缩包内无备用覆盖层" ;;
    zh:err_conflict) echo "! 冲突: 检测到其他桌面模块 '$a1'，请先禁用或卸载。" ;;
    zh:theme_replace) echo "- 替换 /product/media/theme (国行图标、默认主题、小部件)。" ;;
    zh:theme_hid) echo "  已隐藏 $a1 个系统默认主题文件。" ;;
    zh:theme_hint) echo "  重启后如需刷新图标，请在主题商店重新应用默认主题。" ;;
    zh:err_whiteout) echo "! 错误: 无法隐藏 $a1" ;;
    zh:cn_aod) echo "- 已启用国行息屏显示 (MIUIAodCN)" ;;
    zh:cn_av) echo "- 已启用国行负一屏 (已隐藏国际版负一屏)" ;;
    zh:hybrid_warn) echo "! 提示 (Hybrid-Mount): 请执行 'sync; sync' 后重启，再执行一次 'sync; sync' 并重启。" ;;
    zh:done1) echo "- 安装完成！重启后将隐藏 POCO 桌面并启用澎湃 OS 国行桌面。" ;;
    zh:done2) echo "  如需恢复 POCO 桌面，禁用或卸载本模块并重启即可。" ;;

    # --- Spanish ---
    es:mgr) echo "- Gestor root: $a1" ;;
    es:dev) echo "- Dispositivo: $a1, API $a2" ;;
    es:ver) echo "- Versión del módulo: $a1" ;;
    es:launcher) echo "- Launcher: $a1" ;;
    es:aod) echo "- AOD: $a1" ;;
    es:av) echo "- App Vault: $a1" ;;
    es:rt_rust) echo "- Entorno: Rust/Flutter (.rust_runtime)" ;;
    es:rt_dex) echo "- Entorno: Java/DEX (framework stock)" ;;
    es:warn_sdk) echo "! Aviso: el módulo es para API $a1, tu ROM es API $a2." ;;
    es:err_apk) echo "! Error: falta HyperOSLauncher.apk en el ZIP" ;;
    es:err_xml) echo "! Error: falta el XML de permisos privapp" ;;
    es:recents_stock) echo "- Recientes/Gestos: usando $a1 del sistema" ;;
    es:recents_fb) echo "- Recientes/Gestos: usando overlay integrado" ;;
    es:err_recents) echo "! Error: falta $a1 en la ROM y en el módulo" ;;
    es:err_conflict) echo "! Conflicto: el módulo '$a1' ya reemplaza el launcher. Desactívalo primero." ;;
    es:theme_replace) echo "- Reemplazando /product/media/theme (iconos CN y tema por defecto)." ;;
    es:theme_hid) echo "  Ocultados $a1 archivos del tema original." ;;
    es:theme_hint) echo "  Tras reiniciar, vuelve a aplicar el tema predeterminado si es necesario." ;;
    es:err_whiteout) echo "! Error: no se pudo ocultar $a1" ;;
    es:cn_aod) echo "- CN AOD activado (MIUIAodCN)" ;;
    es:cn_av) echo "- CN App Vault activado" ;;
    es:hybrid_warn) echo "! Aviso (Hybrid-Mount): ejecuta 'sync; sync', reinicia, y repite una vez más." ;;
    es:done1) echo "- ¡Listo! Tras reiniciar se ocultará POCO Launcher y se activará CN HyperOS Launcher." ;;
    es:done2) echo "  Desactiva o elimina este módulo y reinicia para restaurar POCO Launcher." ;;

    # --- Portuguese ---
    pt:mgr) echo "- Gerenciador root: $a1" ;;
    pt:dev) echo "- Dispositivo: $a1, API $a2" ;;
    pt:ver) echo "- Versão do módulo: $a1" ;;
    pt:launcher) echo "- Launcher: $a1" ;;
    pt:aod) echo "- AOD: $a1" ;;
    pt:av) echo "- App Vault: $a1" ;;
    pt:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    pt:rt_dex) echo "- Runtime: Java/DEX (framework padrão)" ;;
    pt:warn_sdk) echo "! Aviso: módulo feito para API $a1, seu sistema é API $a2." ;;
    pt:err_apk) echo "! Erro: HyperOSLauncher.apk ausente no ZIP" ;;
    pt:err_xml) echo "! Erro: XML de permissões privapp ausente" ;;
    pt:recents_stock) echo "- Recentes/Gestos: usando $a1 do sistema" ;;
    pt:recents_fb) echo "- Recentes/Gestos: usando overlay interno" ;;
    pt:err_recents) echo "! Erro: a ROM não possui $a1 e o módulo não tem fallback" ;;
    pt:err_conflict) echo "! Conflito: o módulo '$a1' também substitui o launcher. Desative-o primeiro." ;;
    pt:theme_replace) echo "- Substituindo /product/media/theme (ícones CN e tema padrão)." ;;
    pt:theme_hid) echo "  $a1 arquivos do tema original ocultados." ;;
    pt:theme_hint) echo "  Após reiniciar, reaplique o tema padrão na Loja de Temas se necessário." ;;
    pt:err_whiteout) echo "! Erro: não foi possível ocultar $a1" ;;
    pt:cn_aod) echo "- CN AOD ativado (MIUIAodCN)" ;;
    pt:cn_av) echo "- CN App Vault ativado" ;;
    pt:hybrid_warn) echo "! Aviso (Hybrid-Mount): execute 'sync; sync', reinicie e repita mais uma vez." ;;
    pt:done1) echo "- Concluído! Após reiniciar, o POCO Launcher será ocultado e o CN HyperOS Launcher será ativado." ;;
    pt:done2) echo "  Desative ou remova este módulo e reinicie para restaurar o POCO Launcher." ;;

    # --- Indonesian ---
    id:mgr) echo "- Manajer root: $a1" ;;
    id:dev) echo "- Perangkat: $a1, API $a2" ;;
    id:ver) echo "- Versi modul: $a1" ;;
    id:launcher) echo "- Launcher: $a1" ;;
    id:aod) echo "- AOD: $a1" ;;
    id:av) echo "- App Vault: $a1" ;;
    id:rt_rust) echo "- Runtime: Rust/Flutter (.rust_runtime)" ;;
    id:rt_dex) echo "- Runtime: Java/DEX (framework bawaan)" ;;
    id:warn_sdk) echo "! Peringatan: modul untuk API $a1, perangkat menggunakan API $a2." ;;
    id:err_apk) echo "! Galat: HyperOSLauncher.apk tidak ditemukan di ZIP" ;;
    id:err_xml) echo "! Galat: daftar izin privapp tidak ditemukan" ;;
    id:recents_stock) echo "- Gestur/Recents: menggunakan $a1 bawaan ROM" ;;
    id:recents_fb) echo "- Gestur/Recents: menggunakan overlay cadangan modul" ;;
    id:err_recents) echo "! Galat: ROM tidak memiliki $a1 dan modul tidak punya cadangan" ;;
    id:err_conflict) echo "! Konflik: modul '$a1' juga mengganti launcher. Nonaktifkan terlebih dahulu." ;;
    id:theme_replace) echo "- Mengganti /product/media/theme (ikon CN & tema bawaan)." ;;
    id:theme_hid) echo "  Menyembunyikan $a1 file tema bawaan." ;;
    id:theme_hint) echo "  Setelah reboot, terapkan ulang tema Default di Theme Store jika perlu." ;;
    id:err_whiteout) echo "! Galat: gagal menyembunyikan $a1" ;;
    id:cn_aod) echo "- CN AOD diaktifkan (MIUIAodCN)" ;;
    id:cn_av) echo "- CN App Vault diaktifkan" ;;
    id:hybrid_warn) echo "! Catatan (Hybrid-Mount): jalankan 'sync; sync', reboot, lalu ulangi sekali lagi." ;;
    id:done1) echo "- Selesai! Setelah reboot, POCO Launcher disembunyikan dan CN HyperOS Launcher aktif." ;;
    id:done2) echo "  Nonaktifkan atau hapus modul ini lalu reboot untuk kembali ke POCO Launcher." ;;

    # --- Turkish ---
    tr:mgr) echo "- Root yöneticisi: $a1" ;;
    tr:dev) echo "- Cihaz: $a1, API $a2" ;;
    tr:ver) echo "- Modül sürümü: $a1" ;;
    tr:launcher) echo "- Başlatıcı: $a1" ;;
    tr:aod) echo "- AOD: $a1" ;;
    tr:av) echo "- App Vault: $a1" ;;
    tr:rt_rust) echo "- Çalışma zamanı: Rust/Flutter (.rust_runtime)" ;;
    tr:rt_dex) echo "- Çalışma zamanı: Java/DEX (stok çerçeve)" ;;
    tr:warn_sdk) echo "! Uyarı: modül API $a1 için derlendi, telefon API $a2." ;;
    tr:err_apk) echo "! Hata: ZIP içinde HyperOSLauncher.apk eksik" ;;
    tr:err_xml) echo "! Hata: privapp izin dosyası eksik" ;;
    tr:recents_stock) echo "- Son Uygulamalar/Hareketler: sistem $a1 kullanılıyor" ;;
    tr:recents_fb) echo "- Son Uygulamalar/Hareketler: dahili yedek katman kullanılıyor" ;;
    tr:err_recents) echo "! Hata: ROM'da $a1 yok ve modülde yedek katman bulunamadı" ;;
    tr:err_conflict) echo "! Çakışma: '$a1' modülü de başlatıcıyı değiştiriyor. Önce devre dışı bırakın." ;;
    tr:theme_replace) echo "- /product/media/theme değiştiriliyor (CN simgeler ve varsayılan tema)." ;;
    tr:theme_hid) echo "  $a1 adet stok tema dosyası gizlendi." ;;
    tr:theme_hint) echo "  Yeniden başlattıktan sonra gerekirse Temalar uygulamasından Varsayılan temayı uygulayın." ;;
    tr:err_whiteout) echo "! Hata: $a1 gizlenemedi" ;;
    tr:cn_aod) echo "- CN AOD etkinleştirildi (MIUIAodCN)" ;;
    tr:cn_av) echo "- CN App Vault etkinleştirildi" ;;
    tr:hybrid_warn) echo "! Uyarı (Hybrid-Mount): 'sync; sync' çalıştırıp yeniden başlatın, ardından bir kez daha tekrarlayın." ;;
    tr:done1) echo "- Tamamlandı! Yeniden başlatmadan sonra POCO Launcher gizlenecek ve CN HyperOS Launcher aktif olacak." ;;
    tr:done2) echo "  POCO Launcher'a dönmek için bu modülü devre dışı bırakın veya kaldırıp yeniden başlatın." ;;

    # --- English (Default fallback) ---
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
    *:err_whiteout) echo "! Error: couldn't hide $a1" ;;
    *:cn_aod) echo "- CN AOD enabled (MIUIAodCN, stock MIUIAod hidden)" ;;
    *:cn_av) echo "- CN App Vault enabled (MIUIGlobalMinusScreenWidget hidden)" ;;
    *:hybrid_warn) echo "! Update notice (Hybrid-Mount): run 'sync; sync', reboot, then 'sync; sync' and reboot again." ;;
    *:done1) echo "- Done! After reboot, POCO Launcher is hidden and CN HyperOS Launcher is active." ;;
    *:done2) echo "  Disable or remove this module and reboot to restore POCO Launcher." ;;
  esac
}

# Detect root manager
IS_KSU=0
MGR_NAME="Magisk"
if [ -n "$KSU" ] || [ -n "$KERNELSU_VER" ]; then
  IS_KSU=1
  MGR_NAME="KernelSU${KSU_VER:+ ($KSU_VER)}"
elif [ -n "$APATCH" ]; then
  MGR_NAME="APatch${APATCH_VER:+ ($APATCH_VER)}"
elif [ -n "$MAGISK_VER" ]; then
  MGR_NAME="Magisk ($MAGISK_VER)"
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

# Prevent conflicts with other active launcher-replacing modules (auto-remove legacy HOSF7 IDs if upgrading)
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

chmod 0755 "$MODPATH/service.sh" 2>/dev/null || true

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

if [ -d "/data/adb/modules/$MY_ID" ] && [ -e /data/adb/modules/hybrid_mount ]; then
  ui_print "$(msg hybrid_warn)"
fi

ui_print "$(msg done1)"
ui_print "$(msg done2)"
