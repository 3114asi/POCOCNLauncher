#!/system/bin/sh
# Action button handler (KernelSU / Magisk 27+ / APatch)
# Opens the project support & payment page and prints current details.

DONATE_URL="https://github.com/3114asi/POCOCNLauncher/blob/main/DONATE.md"

echo "=========================================="
echo "  POCOCNLauncher — Support & Updates"
echo "=========================================="
echo ""

HM_DIR=/data/adb/modules/hybrid_mount
if [ ! -d "$HM_DIR" ] || [ -f "$HM_DIR/disable" ] || [ -f "$HM_DIR/remove" ]; then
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
echo "Opening support page..."
echo ""

am start -a android.intent.action.VIEW -d "$DONATE_URL" >/dev/null 2>&1 || \
  echo "Open in browser: $DONATE_URL"
