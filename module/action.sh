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
echo "Thank you for using POCOCNLauncher!"
echo "If smooth HyperOS animations make your phone"
echo "feel like a true flagship, consider supporting"
echo "the project so updates stay fast and ad-free."
echo ""
echo "International Card (Mastercard): 5324 1030 0026 8490"
echo "Russian Card (MIR):              2204 3206 8152 8073"
echo "Support page: https://3114asi.github.io/POCOCNLauncher/donate.html"
echo ""
