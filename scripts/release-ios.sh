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
(scripts/.ios-last-build), or the git commit count if that is higher.

Authentication for the upload, either:
  * an App Store Connect API key: set ASC_KEY_ID, ASC_ISSUER_ID and ASC_KEY_PATH
    (path to AuthKey_XXXX.p8) in scripts/local.env or the environment, or
  * an Apple account signed in to Xcode (Settings > Accounts).
Team: --team, FJELIA_TEAM_ID, or the project's signing team.
EOF
}
team="${FJELIA_TEAM_ID:-}"
# Git-ignored: the commit count alone falls behind once several builds are
# uploaded from one commit, and App Store Connect refuses a used number.
last_build_file=scripts/.ios-last-build
build_number=""
upload=1
while [ "$#" -gt 0 ]; do
  case "$1" in
    --team|--build-number)
      [ "$#" -ge 2 ] && [ -n "$2" ] || { usage >&2; exit 2; }
      if [ "$1" = --team ]; then team="$2"; else build_number="$2"; fi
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
echo "Build number: $build_number"
# flutter build ipa picks a team by itself when the project names none (it
# once chose one Xcode had no account for); the team from above wins.
[ -n "$team" ] && export FLUTTER_XCODE_DEVELOPMENT_TEAM="$team"
command -v flutter >/dev/null
command -v xcodebuild >/dev/null
bash scripts/ensure-metal-toolchain.sh
python3 scripts/trust-mlx-plugin.py

options="$(mktemp -t fjelia-export.XXXXXX)"
trap 'rm -f "$options"' EXIT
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

flutter pub get
flutter pub run build_runner build
# flutter build ipa exits 0 even when the export fails, so clear old IPAs to
# make the ls below fail instead of picking up a previous build.
rm -rf build/ios/ipa
flutter build ipa --release --no-pub --build-number "$build_number" \
  --export-options-plist "$options" ${DEFINES[@]+"${DEFINES[@]}"}

auth=()
if [ -n "${ASC_KEY_ID:-}" ]; then
  auth=(-authenticationKeyID "$ASC_KEY_ID"
        -authenticationKeyIssuerID "${ASC_ISSUER_ID:?set ASC_ISSUER_ID}"
        -authenticationKeyPath "${ASC_KEY_PATH:?set ASC_KEY_PATH}")
fi

# flutter's own export may not update provisioning profiles; a profile made
# before the current distribution certificate then fails ("doesn't include
# signing certificate"). Export again with profile updates allowed.
if ! ls build/ios/ipa/*.ipa >/dev/null 2>&1; then
  echo "Flutter's export failed; exporting with provisioning updates allowed."
  xcodebuild -exportArchive -archivePath build/ios/archive/Runner.xcarchive \
    -exportOptionsPlist "$options" -exportPath build/ios/ipa \
    -allowProvisioningUpdates ${auth[@]+"${auth[@]}"}
fi
ls build/ios/ipa/*.ipa

if [ "$upload" -eq 1 ]; then
  # Upload the archive in a second step so the IPA above is always kept locally.
  sed -i '' 's#<string>export</string>#<string>upload</string>#' "$options"
  xcodebuild -exportArchive -archivePath build/ios/archive/Runner.xcarchive \
    -exportOptionsPlist "$options" -exportPath build/ios/upload \
    -allowProvisioningUpdates ${auth[@]+"${auth[@]}"}
  echo "$build_number" >"$last_build_file"
  echo "Uploaded build $build_number. It appears in TestFlight after Apple's processing (~5-30 min)."
fi
