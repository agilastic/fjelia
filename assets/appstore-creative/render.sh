#!/usr/bin/env bash
# Renders the App Store header and search-results images at their exact
# sizes with a headless Chromium browser, then drops the alpha channel
# (App Store Connect refuses images with one).
#   assets/appstore-creative/render.sh            # the two PNGs
#   assets/appstore-creative/render.sh --guides   # with the safe area outlined
set -euo pipefail
cd "$(dirname "$0")"
browser="${CHROMIUM:-/Applications/Brave Browser.app/Contents/MacOS/Brave Browser}"
guides=""
[ "${1:-}" = "--guides" ] && guides=1
out=..
render() { # name width height
  local page="$PWD/$1.html" png="$out/fjelia-appstore-$1-$2x$3.png"
  if [ -n "$guides" ]; then
    sed 's/<body>/<body class="guides">/' "$1.html" > ".$1-guides.html"
    page="$PWD/.$1-guides.html"
    png="$PWD/.$1-guides.png"
  fi
  "$browser" --headless=new --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=1 --window-size="$2,$3" \
    --virtual-time-budget=8000 --screenshot="$png" "file://$page" 2>/dev/null
  # No alpha: flatten through JPEG-free PNG conversion.
  sips -s format png -s hasAlpha no "$png" --out "$png" >/dev/null 2>&1 || true
  python3 - "$png" <<'EOF'
import sys, struct, zlib
p = sys.argv[1]
d = open(p, 'rb').read()
w, h = struct.unpack('>II', d[16:24])
ct = d[25]
print(f"{p}: {w}x{h} colour type {ct} ({'alpha' if ct in (4, 6) else 'no alpha'})")
EOF
}
render header 3840 1646
render search 3840 2560
