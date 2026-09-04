#!/usr/bin/env bash
# ============================================================================
# Genera los tres PDF de casos de estudio a partir de los HTML de esta carpeta.
# ----------------------------------------------------------------------------
# Uso, desde la carpeta del proyecto:
#
#     bash informes/_fuente/generar.sh
#
# Los PDF quedan en informes/0X-campana.pdf, que es donde los busca la landing.
# ============================================================================
set -euo pipefail

FUENTE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SALIDA="$(dirname "$FUENTE")"

# Chrome o, si no está, Edge.
CHROME="/c/Program Files/Google/Chrome/Application/chrome.exe"
[ -x "$CHROME" ] || CHROME="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
[ -x "$CHROME" ] || { echo "No encontré Chrome ni Edge."; exit 1; }

for caso in 01 02 03; do
  html="$FUENTE/$caso-campana.html"
  pdf="$SALIDA/$caso-campana.pdf"
  [ -f "$html" ] || { echo "Falta $html, lo salto."; continue; }

  # --allow-file-access-from-files deja que el HTML cargue caso.css desde disco.
  "$CHROME" --headless --disable-gpu --no-sandbox \
            --allow-file-access-from-files \
            --no-pdf-header-footer --virtual-time-budget=20000 \
            --print-to-pdf="$(cygpath -w "$pdf")" \
            "$(cygpath -w "$html")" 2>/dev/null

  echo "✓ $caso-campana.pdf"
done

echo
echo "Listo. Los tres PDF están en la carpeta informes/."
