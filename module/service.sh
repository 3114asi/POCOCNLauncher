#!/system/bin/sh
# Universal boot service for Magisk / KernelSU / KernelSU-Next / APatch:
# 1. Enables rust.runtime_active=1 when .rust_runtime is bundled (HOS4).
# 2. Assigns com.miui.home as the default HOME role holder.
# 3. On KernelSU/KernelSU-Next, ensures umount_modules=false for com.miui.home
#    and com.miui.personalassistant so mounted system files remain visible.

MODDIR=${0%/*}
HOME_PKG=com.miui.home
APPVAULT_PKG=com.miui.personalassistant
ROLE=android.app.role.HOME
HAS_APPVAULT=0
[ -f "$MODDIR/system/product/priv-app/MIUIPersonalAssistant/MIUIPersonalAssistant.apk" ] && HAS_APPVAULT=1

set_prop_safe() {
  for rp in "$(command -v resetprop 2>/dev/null)" /data/adb/ksu/bin/resetprop /data/adb/magisk/resetprop /data/adb/ap/bin/resetprop; do
    if [ -n "$rp" ] && [ -x "$rp" ]; then
      "$rp" -n "$1" "$2" >/dev/null 2>&1 && return 0
    fi
  done
  setprop "$1" "$2" >/dev/null 2>&1 || true
}

if [ -f "$MODDIR/.rust_runtime" ]; then
  set_prop_safe rust.runtime_active 1
fi

# Clean stale unsigned files in /data/system/theme left by legacy CN-icon scripts.
# IconCustomizer reads /product/media/theme/miui_mod_icons/, whereas ThemeReceiver-drm
# scans /data/system/theme/ every ~8h; unremovable files owned by system_theme trigger
# DRM_ERROR_ASSET_NOT_MATCH -> CONFIG_THEME_CHANGED -> Launcher Flutter engine relaunch.
cleanup_theme_drm_trap() {
  [ -d "$MODDIR/system/product/media/theme" ] || return 0
  if [ -e /data/system/theme/miui_mod_icons ] || [ -e /data/system/theme/default ]; then
    rm -rf /data/system/theme/miui_mod_icons /data/system/theme/default 2>/dev/null || true
    rm -rf /data/system/theme_magic/customized_icons/* 2>/dev/null || true
    if [ -f /data/system/theme_magic/drm.log ] && grep -q 'miui_mod_icons' /data/system/theme_magic/drm.log 2>/dev/null; then
      : > /data/system/theme_magic/drm.log 2>/dev/null || true
    fi
    log -t POCOCNLauncher "Cleaned stale /data/system/theme/miui_mod_icons to prevent 8h ThemeReceiver-drm CONFIG_THEME_CHANGED launcher reload"
  fi
}
cleanup_theme_drm_trap

# Detect root manager (Magisk uses built-in Magic Mount; KSU/APatch require Hybrid-Mount)
KSUD_BIN=""
for k in "$(command -v ksud 2>/dev/null)" /data/adb/ksud /data/adb/ksu/bin/ksud; do
  if [ -n "$k" ] && [ -x "$k" ]; then
    KSUD_BIN="$k"
    break
  fi
done

IS_MAGISK=0
if [ -z "$KSUD_BIN" ] && [ ! -d /data/adb/ap ] && { command -v magisk >/dev/null 2>&1 || [ -d /data/adb/magisk ]; }; then
  IS_MAGISK=1
fi

# Check active metamodule presence (only on KernelSU / APatch) and reflect status in module.prop & log
detect_metamodule() {
  found_id=""
  found_name=""
  found_state="missing"
  for d in /data/adb/modules/*; do
    [ -d "$d" ] || continue
    id=${d##*/}
    is_meta=0
    case "$id" in
      hybrid_mount|meta-overlayfs|meta_overlayfs|magic_mount_rs|mountify|nomount|NoMount) is_meta=1 ;;
    esac
    if [ "$is_meta" -eq 0 ] && [ -f "$d/module.prop" ] && grep -q '^metamodule=1$' "$d/module.prop" 2>/dev/null; then
      is_meta=1
    fi
    [ "$is_meta" -eq 1 ] || continue
    if [ -f "$d/remove" ]; then
      continue
    fi
    name=$(sed -n 's/^name=//p' "$d/module.prop" 2>/dev/null | head -n 1)
    [ -n "$name" ] || name="$id"
    if [ -f "$d/disable" ]; then
      if [ "$found_state" = "missing" ]; then
        found_id="$id"
        found_name="$name"
        found_state="disabled"
      fi
      continue
    fi
    found_id="$id"
    found_name="$name"
    found_state="ok"
    break
  done
  META_ID="$found_id"
  META_NAME="$found_name"
  META_STATE="$found_state"
}

META_ID=""
META_NAME=""
META_STATE="ok"
HM_MISSING=0
if [ "$IS_MAGISK" -eq 0 ]; then
  detect_metamodule
  if [ "$META_STATE" != "ok" ]; then
    HM_MISSING=1
  else
    case "$META_ID" in
      *nomount*|*NoMount*)
        log -t POCOCNLauncher "INFO: Detected $META_NAME ($META_ID). Note: whiteout hiding for MiLauncherGlobal requires OverlayFS/Hybrid-Mount."
        ;;
    esac
  fi
fi

PROP_FILE="$MODDIR/module.prop"
ORIG_DESC_FILE="$MODDIR/.orig_description"
if [ -f "$PROP_FILE" ]; then
  if [ ! -f "$ORIG_DESC_FILE" ]; then
    sed -n 's/^description=//p' "$PROP_FILE" | head -n 1 > "$ORIG_DESC_FILE"
  fi
  ORIG_DESC=$(cat "$ORIG_DESC_FILE" 2>/dev/null)
  if [ "$HM_MISSING" -eq 1 ]; then
    touch "$MODDIR/.hybrid_mount_missing" 2>/dev/null || true
    log -t POCOCNLauncher "WARNING: No active metamodule (Hybrid-Mount / meta-overlayfs) found. Install one for proper operation."
    if [ -n "$ORIG_DESC" ] && ! grep -q '^description=⚠️' "$PROP_FILE"; then
      WARN_PREFIX="⚠️ [Hybrid-Mount / метамодуль не установлен! / No active metamodule found — install Hybrid-Mount or meta-overlayfs] "
      NEW_DESC="$WARN_PREFIX$ORIG_DESC"
      awk -v d="$NEW_DESC" 'BEGIN{done=0} /^description=/{if(!done){print "description=" d; done=1; next}} {print}' "$PROP_FILE" > "$PROP_FILE.tmp" && mv "$PROP_FILE.tmp" "$PROP_FILE"
    fi
  else
    rm -f "$MODDIR/.hybrid_mount_missing" 2>/dev/null || true
    if [ -n "$ORIG_DESC" ] && grep -q '^description=⚠️' "$PROP_FILE"; then
      awk -v d="$ORIG_DESC" 'BEGIN{done=0} /^description=/{if(!done){print "description=" d; done=1; next}} {print}' "$PROP_FILE" > "$PROP_FILE.tmp" && mv "$PROP_FILE.tmp" "$PROP_FILE"
    fi
  fi
fi

ensure_no_umount() {
  pkg="$1"
  [ -n "$KSUD_BIN" ] || return 0
  prof=$("$KSUD_BIN" profile get "$pkg" 2>/dev/null) || return 1
  uid=$(printf '%s\n' "$prof" | sed -n 's/.*"uid":[[:space:]]*\([0-9][0-9]*\).*/\1/p' | head -n 1)
  [ -n "$uid" ] || return 1
  if printf '%s\n' "$prof" | grep -q '"umount_modules":[[:space:]]*false' && \
     printf '%s\n' "$prof" | grep -q '"stored":[[:space:]]*true'; then
    return 0
  fi
  printf '{"key":"%s","uid":%s,"stored":true,"allow_su":false,"non_root":{"use_default":false,"umount_modules":false}}\n' "$pkg" "$uid" | \
    "$KSUD_BIN" profile set - >/dev/null 2>&1 || return 1
  am force-stop "$pkg" >/dev/null 2>&1 || true
  return 0
}

home_prof_done=0
home_role_done=0
av_done=0
[ -z "$KSUD_BIN" ] && { home_prof_done=1; av_done=1; }
[ "$HAS_APPVAULT" -eq 0 ] && av_done=1

i=0
while [ $i -lt 120 ]; do
  if [ "$home_prof_done" -eq 0 ] || [ "$home_role_done" -eq 0 ]; then
    if pm path "$HOME_PKG" >/dev/null 2>&1; then
      if [ "$home_prof_done" -eq 0 ]; then
        ensure_no_umount "$HOME_PKG" && home_prof_done=1
      fi
      if [ "$home_role_done" -eq 0 ]; then
        holder=$(cmd role get-role-holders --user 0 "$ROLE" 2>/dev/null)
        if [ "$holder" != "$HOME_PKG" ]; then
          cmd role add-role-holder --user 0 "$ROLE" "$HOME_PKG" >/dev/null 2>&1 || true
          holder=$(cmd role get-role-holders --user 0 "$ROLE" 2>/dev/null)
        fi
        [ "$holder" = "$HOME_PKG" ] && home_role_done=1
      fi
    fi
  fi
  if [ "$av_done" -eq 0 ] && pm path "$APPVAULT_PKG" >/dev/null 2>&1; then
    ensure_no_umount "$APPVAULT_PKG" && av_done=1
  fi
  [ "$home_prof_done" -eq 1 ] && [ "$home_role_done" -eq 1 ] && [ "$av_done" -eq 1 ] && exit 0
  sleep 1
  i=$((i + 1))
done
