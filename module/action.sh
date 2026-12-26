#!/system/bin/sh
# Action button handler (KernelSU / Magisk 27+ / APatch)
# Prints module status and support details directly in the terminal.

echo "=========================================="
echo "  POCOCNLauncher — Status & Support"
echo "=========================================="
echo ""

IS_MAGISK=0
if [ ! -x /data/adb/ksud ] && [ ! -x /data/adb/ksu/bin/ksud ] && [ ! -d /data/adb/ap ] && { command -v magisk >/dev/null 2>&1 || [ -d /data/adb/magisk ]; }; then
  IS_MAGISK=1
fi

if [ "$IS_MAGISK" -eq 0 ]; then
  META_ID=""
  META_NAME=""
  META_STATE="missing"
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
    [ -f "$d/remove" ] && continue
    name=$(sed -n 's/^name=//p' "$d/module.prop" 2>/dev/null | head -n 1)
    [ -n "$name" ] || name="$id"
    if [ -f "$d/disable" ]; then
      if [ "$META_STATE" = "missing" ]; then
        META_ID="$id"; META_NAME="$name"; META_STATE="disabled"
      fi
      continue
    fi
    META_ID="$id"; META_NAME="$name"; META_STATE="ok"
    break
  done
  if [ "$META_STATE" = "ok" ]; then
    case "$META_ID" in
      *nomount*|*NoMount*)
        echo "[!] WARNING: $META_NAME ($META_ID) detected — it may not support c 0 0 whiteout hiding."
        echo "[!] Use Hybrid-Mount or meta-overlayfs if stock POCO Launcher stays visible."
        ;;
      *)
        echo "[OK] Metamodule active: $META_NAME ($META_ID)"
        ;;
    esac
    echo ""
  else
    echo "[!] WARNING: No active metamodule (Hybrid-Mount / meta-overlayfs) found!"
    echo "[!] Install Hybrid-Mount or meta-overlayfs for proper POCOCNLauncher operation."
    echo ""
  fi
fi

if [ -d /data/adb/modules/poco_cn_launcher/system/product/media/theme ]; then
  if [ -e /data/system/theme/miui_mod_icons ] || [ -e /data/system/theme/default ]; then
    rm -rf /data/system/theme/miui_mod_icons /data/system/theme/default 2>/dev/null || true
    rm -rf /data/system/theme_magic/customized_icons/* 2>/dev/null || true
    if [ -f /data/system/theme_magic/drm.log ] && grep -q 'miui_mod_icons' /data/system/theme_magic/drm.log 2>/dev/null; then
      : > /data/system/theme_magic/drm.log 2>/dev/null || true
    fi
    echo "[+] Fixed: removed stale /data/system/theme/miui_mod_icons (8h reload loop)."
  else
    echo "[OK] Theme DRM status: clean (no 8h launcher reload loop)."
  fi
  echo ""
fi
echo "Thank you for using POCOCNLauncher!"
echo "If smooth HyperOS animations make your phone"
echo "feel like a true flagship, consider supporting"
echo "the project so updates stay fast and ad-free."
echo ""
echo "International Card (Mastercard): 5324 1030 0026 8490"
echo "Russian Card (MIR):              2204 3206 8152 8073"
echo "Support page: https://3114asi.github.io/POCOCNLauncher/donate.html"
echo ""
