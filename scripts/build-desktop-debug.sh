#!/usr/bin/env bash
# Build Fjelia desktop (sibling ../fjelia-desktop) in Flutter DEBUG mode with
# sync debug output; mirrors build-desktop.sh but calls scripts/build-debug.sh.
killall fjelia-desktop 2>/dev/null || true
killall fjelia_desktop 2>/dev/null || true
set -euo pipefail
desktop="$(cd "$(dirname "$0")/../.." && pwd)/fjelia-desktop"
case "${1:-}" in
  -h|--help)
    cat <<'EOT'
Usage: scripts/build-desktop-debug.sh
Builds ../fjelia-desktop/scripts/build-debug.sh (Flutter --debug).
Needs fjelia-desktop and fjelia-core checked out next to this repository.
For live `[fjelia_sync_debug]` logs prefer `flutter run -d macos --debug`.
EOT
    exit 0 ;;
esac
[ -x "$desktop/scripts/build-debug.sh" ] || {
  echo "fjelia-desktop/scripts/build-debug.sh not found" >&2; exit 1; }
exec "$desktop/scripts/build-debug.sh" "$@"
