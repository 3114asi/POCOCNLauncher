#!/system/bin/sh
# Action button handler (KernelSU / Magisk 27+ / APatch)
# Opens the project support & payment page and prints current details.

DONATE_URL="https://github.com/3114asi/POCOCNLauncher/blob/main/DONATE.md"

echo "=========================================="
echo "  POCOCNLauncher — Support & Updates"
echo "=========================================="
echo ""
echo "Thank you for using POCOCNLauncher!"
echo "If smooth HyperOS animations make your phone"
echo "feel like a true flagship, consider supporting"
echo "the project so updates stay fast and ad-free."
echo ""
echo "Bank Card: 5324 1030 0026 8490"
echo "Opening support page..."
echo ""

am start -a android.intent.action.VIEW -d "$DONATE_URL" >/dev/null 2>&1 || \
  echo "Open in browser: $DONATE_URL"
