#!/usr/bin/env bash
# Regenerates the CV PDFs from cv/cv.html with headless Chrome.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
for lang in en es; do
  out="Walter-Casis-CV-$(echo "$lang" | tr a-z A-Z).pdf"
  "$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
    --virtual-time-budget=3000 --print-to-pdf="$PWD/$out" \
    "file://$PWD/cv.html?lang=$lang" 2>/dev/null
  echo "wrote cv/$out"
done
