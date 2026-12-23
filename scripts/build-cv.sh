#!/bin/sh
# Compile main.tex and publish it as the site's CV. Uses pdflatex if installed, otherwise tectonic.
set -e
cd "$(dirname "$0")/.."
PATH="/Library/TeX/texbin:$PATH"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
if command -v pdflatex >/dev/null; then
  # Twice, so the PDF outline is up to date.
  for _ in 1 2; do
    pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$out" main.tex >/dev/null || {
      tail -30 "$out/main.log"; exit 1; }
  done
elif command -v tectonic >/dev/null; then
  tectonic --chatter minimal -o "$out" main.tex
else
  echo "Install a LaTeX engine first, e.g. brew install tectonic" >&2; exit 1
fi
cp "$out/main.pdf" public/Shabbir_Hussain_CV.pdf
echo "Wrote public/Shabbir_Hussain_CV.pdf"
