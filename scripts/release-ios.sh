#!/usr/bin/env bash
# Archive the iOS app, export an IPA and (by default) upload it to TestFlight.
# Visual Studio App Center was shut down on 2025-03-31, so TestFlight / App Store
# Connect is the replacement for distributing iOS test builds.
set -euo pipefail
cd "$(dirname "$0")/.."
# Optional per-developer settings (git-ignored): FJELIA_TEAM_ID, ASC_KEY_ID, ASC_ISSUER_ID, ASC_KEY_PATH.
[ -f scripts/local.env ] && . scripts/local.env
DEFINES=()
# Without the developer's own switches, see public-defines.sh.
. scripts/public-defines.sh
[ -f secrets.json ] && DEFINES+=(--dart-define-from-file="$(public_defines secrets.json)")
[ -f ../fjelia-service/secrets.json ] && DEFINES+=(--dart-define-from-file="$(public_defines ../fjelia-service/secrets.json)")

usage() {
  cat <<'EOF'
Usage: scripts/release-ios.sh [--team TEAM_ID] [--build-number N] [--no-upload]

Builds a signed release IPA into build/ios/ipa/. Unless --no-upload is given it
is uploaded to App Store Connect (TestFlight) in the same step.

Build number defaults to one above the last upload from this checkout
(scripts/.ios-last-build), or the git commit count if that is higher. When
App Store Connect already has that number, the next one is built and uploaded
(not with --build-number).

Authentication for the upload, either:
  * an App Store Connect API key: set ASC_KEY_ID, ASC_ISSUER_ID and ASC_KEY_PATH
    (path to AuthKey_XXXX.p8) in scripts/local.env or the environment; when
    Apple refuses the key, the Apple account in Xcode is used instead, or
  * an Apple account signed in to Xcode (Settings > Accounts).
Team: --team, FJELIA_TEAM_ID, or the project's signing team.

One release runs at a time; it waits while an archive of the app is running.
EOF
}
team="${FJELIA_TEAM_ID:-}"
# Git-ignored: the commit count alone falls behind once several builds are
# uploaded from one commit, and App Store Connect refuses a used number.
last_build_file=scripts/.ios-last-build
build_number=""
fixed_number=0
upload=1
while [ "$#" -gt 0 ]; do
  case "$1" in
    --team|--build-number)
      [ "$#" -ge 2 ] && [ -n "$2" ] || { usage >&2; exit 2; }
      if [ "$1" = --team ]; then team="$2"; else build_number="$2"; fixed_number=1; fi
      shift 2 ;;
    --no-upload) upload=0; shift ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done
if [ -z "$build_number" ]; then
  commits="$(git rev-list --count HEAD)"
  last="$(cat "$last_build_file" 2>/dev/null || echo 0)"
  build_number=$(( commits > last ? commits : last + 1 ))
fi
# flutter build ipa picks a team by itself when the project names none (it
# once chose one Xcode had no account for); the team from above wins.
[ -n "$team" ] && export FLUTTER_XCODE_DEVELOPMENT_TEAM="$team"
command -v flutter >/dev/null
command -v xcodebuild >/dev/null

# One release at a time: two builds share Xcode's build database and break
# each other ("disk I/O error" in build.db).
mkdir -p build
lock=build/.release-ios.lock
if ! mkdir "$lock" 2>/dev/null; then
  other="$(cat "$lock/pid" 2>/dev/null || true)"
  if [ -n "$other" ] && kill -0 "$other" 2>/dev/null; then
    echo "Another release is running (pid $other)." >&2
    exit 1
  fi
  rm -rf "$lock"
  mkdir "$lock"
fi
echo $$ >"$lock/pid"
options="$(mktemp -t fjelia-export.XXXXXX)"
log="$options.log"
trap 'rm -rf "$lock" "$options" "$log"' EXIT
# An archive started by hand (flutter build ipa) uses the same database.
while pgrep -f "xcodebuild .*-scheme Runner .*archive" >/dev/null; do
  echo "An Xcode archive of this app is still running; waiting for it to end."
  sleep 20
done
# An archive needs a few GB; a full disk shows up as odd Xcode errors.
# -Pk is POSIX (available in KiB, one line per filesystem): works with both
# BSD df and a GNU df (coreutils) on PATH, unlike the BSD-only -g.
free_gb="$(df -Pk . | awk 'NR == 2 {print int($4 / 1048576)}')"
if [ "${free_gb:-0}" -lt 4 ]; then
  echo "Only ${free_gb} GB free; an archive needs several. Free space first, e.g. ~/Library/Developer/Xcode/DerivedData." >&2
  exit 1
fi
[ "${free_gb:-0}" -lt 12 ] && echo "Warning: only ${free_gb} GB free on this disk."

bash scripts/ensure-metal-toolchain.sh
python3 scripts/trust-mlx-plugin.py

cat >"$options" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>method</key><string>app-store-connect</string>
  <key>destination</key><string>export</string>
  <key>signingStyle</key><string>automatic</string>
  <key>uploadSymbols</key><true/>
$( [ -n "$team" ] && printf '  <key>teamID</key><string>%s</string>\n' "$team" )
</dict></plist>
EOF

auth=()
if [ -n "${ASC_KEY_ID:-}" ]; then
  auth=(-authenticationKeyID "$ASC_KEY_ID"
        -authenticationKeyIssuerID "${ASC_ISSUER_ID:?set ASC_ISSUER_ID}"
        -authenticationKeyPath "${ASC_KEY_PATH:?set ASC_KEY_PATH}")
fi

destination() {
  sed -i '' -E "s#<key>destination</key><string>[a-z]+</string>#<key>destination</key><string>$1</string>#" "$options"
}

# Exports the archive to $2 as $1 (export or upload); the output also goes to
# $log. When Apple refuses the API key, it tries again with the Xcode account.
xcode_export() {
  destination "$1"
  local run=(xcodebuild -exportArchive -archivePath build/ios/archive/Runner.xcarchive
             -exportOptionsPlist "$options" -exportPath "$2" -allowProvisioningUpdates)
  if [ "${#auth[@]}" -gt 0 ]; then
    "${run[@]}" "${auth[@]}" 2>&1 | tee "$log" && return 0
    grep -q -E "Unable to authenticate|Auth error|NOT_AUTHORIZED" "$log" || return 1
    echo "App Store Connect refused the API key; using the Apple account in Xcode."
    auth=()
  fi
  "${run[@]}" 2>&1 | tee "$log"
}

flutter pub get
flutter pub run build_runner build
attempt=0
while :; do
  attempt=$((attempt + 1))
  echo "Build number: $build_number"
  # flutter build ipa exits 0 even when the export fails, so clear old IPAs to
  # make the ls below fail instead of picking up a previous build.
  rm -rf build/ios/ipa build/ios/upload
  destination export
  flutter build ipa --release --no-pub --build-number "$build_number" \
    --export-options-plist "$options" ${DEFINES[@]+"${DEFINES[@]}"}

  # flutter's own export may not update provisioning profiles; a profile made
  # before the current distribution certificate then fails ("doesn't include
  # signing certificate"). Export again with profile updates allowed.
  if ! ls build/ios/ipa/*.ipa >/dev/null 2>&1; then
    echo "Flutter's export failed; exporting with provisioning updates allowed."
    xcode_export export build/ios/ipa
  fi
  ls build/ios/ipa/*.ipa
  [ "$upload" -eq 1 ] || exit 0

  # Upload the archive in a second step so the IPA above is always kept locally.
  if xcode_export upload build/ios/upload; then
    echo "$build_number" >"$last_build_file"
    echo "Uploaded build $build_number. It appears in TestFlight after Apple's processing (~5-30 min)."
    exit 0
  fi
  # The number is taken, e.g. an earlier upload went through unseen: remember
  # it and build the next one.
  if grep -q "Redundant Binary Upload" "$log" && [ "$fixed_number" -eq 0 ] && [ "$attempt" -lt 3 ]; then
    echo "$build_number" >"$last_build_file"
    echo "App Store Connect already has build $build_number; building $((build_number + 1))."
    build_number=$((build_number + 1))
    continue
  fi
  echo "Upload failed; the IPA is in build/ios/ipa/. See the messages above." >&2
  exit 1
done
