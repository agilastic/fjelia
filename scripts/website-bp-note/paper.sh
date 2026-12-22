#!/bin/sh
# Builds docs/pulse-wave-blood-pressure.pdf as an IEEE conference paper:
# build.js (page and out/paper.html), paper.js (LaTeX and figures), the
# figures as PDF (rsvg-convert) and the paper (tectonic, IEEEtran).
set -e
cd "$(dirname "$0")"
node build.js ../../docs
node paper.js
for f in out/fig*.svg; do rsvg-convert -f pdf -o "${f%.svg}.pdf" "$f"; done
(cd out && tectonic paper.tex >/dev/null)
cp out/paper.pdf ../../docs/pulse-wave-blood-pressure.pdf
node check.js ../../docs
