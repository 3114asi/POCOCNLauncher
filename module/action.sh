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

HM_DIR=/data/adb/modules/hybrid_mount
if [ "$IS_MAGISK" -eq 0 ] && { [ ! -d "$HM_DIR" ] || [ -f "$HM_DIR/disable" ] || [ -f "$HM_DIR/remove" ]; }; then
  echo "[!] WARNING: Hybrid-Mount is NOT installed or is disabled!"
  echo "[!] Install Hybrid-Mount for proper POCOCNLauncher operation."
  echo ""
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
