#!/usr/bin/env bash
# Build the CV and publish it to the homepage at ../data/sjlee_CV_final.pdf.
# Uses tectonic if available (fetches packages and fonts on demand); otherwise
# falls back to latexmk + xelatex, which needs a full TeX Live install.
set -euo pipefail
cd "$(dirname "$0")"

OUT=build
mkdir -p "$OUT"

if command -v tectonic >/dev/null 2>&1; then
  tectonic -o "$OUT" cv.tex
else
  latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir="$OUT" cv.tex
fi

cp "$OUT/cv.pdf" ../data/sjlee_CV_final.pdf
echo "Updated ../data/sjlee_CV_final.pdf"
