#!/usr/bin/env bash
set -euo pipefail
mkdir -p pdf
for f in docs/java-se/*.md; do
  base="$(basename "$f" .md)"
  pandoc "$f" \
    --from markdown \
    --pdf-engine=xelatex \
    -V mainfont=Helvetica \
    -V monofont=Courier \
    -V geometry:margin=2.2cm \
    --toc --toc-depth=3 \
    -o "pdf/${base}.pdf"
  echo "Built pdf/${base}.pdf"
done
