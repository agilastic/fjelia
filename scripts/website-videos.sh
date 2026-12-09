#!/usr/bin/env bash
# Record the website's app videos on a physical iPhone and cut them.
set -euo pipefail
umask 077
# Optional per-developer settings (git-ignored): FJELIA_IOS_DEVICE.
[ -f "$(dirname "$0")/local.env" ] && . "$(dirname "$0")/local.env"
cd "$(dirname "$0")/.."
# Build-time credentials (see secrets.example.json); absent = services unavailable.
DEFINES=()
[ -f secrets.json ] && DEFINES+=(--dart-define-from-file=secrets.json)
[ -f ../fjelia-service/secrets.json ] && DEFINES+=(--dart-define-from-file=../fjelia-service/secrets.json)

usage() {
  cat <<'EOF'
Usage: fjelia/scripts/website-videos.sh [--device UDID]
       fjelia/scripts/website-videos.sh --cut RECORDING.mov

Without --cut: builds a debug build and, once you have started the iPhone's
own screen recording (Control Center > Screen Recording), installs and
launches it and runs integration_test/website_videos_test.dart: in English,
the plan, a ride and the coach; a strength workout's exercises; Gym mode with
two sets (then discarded); a planned workout down to fuel and sending. Each
video lies between a magenta and a cyan frame. About 2 minutes. Leave the
iPhone untouched until the script says the walk is done, then stop the
recording and copy it to the Mac (AirDrop or Photos).

--cut RECORDING.mov finds the coloured frames and writes docs/video/<name>.mp4
(600 px wide, silent), a .webm for the opening story and the posters, in the
order the last walk played them (build/website-videos/walk.log).

Device: --device, or FJELIA_IOS_DEVICE (set it in scripts/local.env). The iPhone
must be paired, unlocked and in Developer Mode. Reinstall the TestFlight build
afterwards for normal use.
EOF
}

device="${FJELIA_IOS_DEVICE:-}"
cut=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --device|--cut)
      [ "$#" -ge 2 ] && [ -n "$2" ] || { usage >&2; exit 2; }
      case "$1" in --device) device="$2" ;; --cut) cut="$2" ;; esac
      shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done
work=build/website-videos
mkdir -p "$work"

if [ -n "$cut" ]; then
  [ -f "$cut" ] || { echo "No such recording: $cut" >&2; exit 2; }
  python3 - "$cut" "$work/walk.log" <<'EOF'
import os, re, subprocess, sys
rec, log = sys.argv[1], sys.argv[2]
names = re.findall(r'VIDEO start (\S+)', open(log).read())
# One averaged pixel per tenth of a second: magenta opens a video, cyan ends it.
raw = subprocess.run(['ffmpeg', '-v', 'error', '-i', rec, '-vf', 'fps=10,scale=1:1',
                      '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-'],
                     capture_output=True, check=True).stdout
frames = [raw[i:i + 3] for i in range(0, len(raw), 3)]
def kind(p):
    r, g, b = p
    if r > 170 and b > 170 and g < 90: return 'm'
    if g > 170 and b > 170 and r < 90: return 'c'
    return '.'
seq = ''.join(kind(p) for p in frames)
starts = [m.end() / 10 for m in re.finditer(r'm+', seq)]
stops = [m.start() / 10 for m in re.finditer(r'c+', seq)]
# Pair each end with the start before it; a recording may hold more (an
# earlier, interrupted walk): the last walk's videos are the last pairs.
pairs = []
for b in stops:
    before = [a for a in starts if a < b]
    if before and (not pairs or before[-1] > pairs[-1][1]):
        pairs.append((before[-1], b))
if len(pairs) < len(names):
    sys.exit(f'Found {len(pairs)} videos in the recording, expected {len(names)}: {names}')
for name, (a, b) in zip(names, pairs[-len(names):]):
    a, b = a + .3, b - .2
    out = f'docs/video/{name}'
    # The recording dot in the Dynamic Island, painted black.
    dot = 'format=rgb24,drawbox=x=iw*0.294:y=ih*0.0248:w=iw*0.062:h=ih*0.027:color=black:t=fill'
    vf = f'{dot},scale=600:-2:flags=lanczos,fps=30'
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-ss', f'{a:.2f}', '-to', f'{b:.2f}', '-i', rec,
                    '-vf', vf, '-an', '-c:v', 'libx264', '-crf', '28', '-preset', 'slow',
                    '-pix_fmt', 'yuv420p', '-movflags', '+faststart', f'{out}.mp4'], check=True)
    if name == 'hero-training-story':
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', f'{out}.mp4', '-an', '-c:v', 'libvpx-vp9',
                        '-crf', '36', '-b:v', '0', f'{out}.webm'], check=True)
    # ffmpeg here may lack a WebP encoder: the WebP poster goes through cwebp.
    frame = f'{out}-poster.png'
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-ss', '0.5', '-i', f'{out}.mp4', '-frames:v', '1',
                    frame], check=True)
    if name == 'hero-training-story':
        subprocess.run(['cwebp', '-quiet', '-q', '82', frame, '-o', f'{out}-poster.webp'], check=True)
    else:
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', frame, '-q:v', '3', f'{out}-poster.jpg'],
                       check=True)
    os.remove(frame)
    print(f'{out}.mp4 {b - a:.1f} s')
EOF
  exit
fi

[ -n "$device" ] || { echo "No device: pass --device or set FJELIA_IOS_DEVICE." >&2; exit 2; }
log="$work/walk.log"
: > "$log"
echo "Building (log: $log) ..."
flutter build ios --debug -t integration_test/website_videos_test.dart \
  ${DEFINES[@]+"${DEFINES[@]}"} >> "$log" 2>&1 < /dev/null

echo
echo "On the iPhone: unlock it, go to the home screen and start Screen Recording"
if [ -t 0 ]; then
  echo "(Control Center > Screen Recording). Then press Enter here."
  read -r _
else
  # Run without a terminal (e.g. by an agent): a countdown instead of Enter.
  echo "(Control Center > Screen Recording). The app starts in ${FJELIA_VIDEO_COUNTDOWN:-30} seconds."
  sleep "${FJELIA_VIDEO_COUNTDOWN:-30}"
fi

# flutter test -d does not find the VM service of a debug app on iOS 26;
# flutter run with DDS off does (as in dev-ios.sh).
[ -n "${FJELIA_VIDEO_DISCARD_SINCE:-}" ] && DEFINES+=(--dart-define=VIDEO_DISCARD_SINCE="$FJELIA_VIDEO_DISCARD_SINCE")
# Garmin notifications stay off: the debug build would ask to set them up
# over the whole walk.
DEFINES+=(--dart-define=FJELIA_NO_GARMIN_PUSH=true)
flutter run --debug --no-dds -d "$device" -t integration_test/website_videos_test.dart \
  ${DEFINES[@]+"${DEFINES[@]}"} >> "$log" 2>&1 < /dev/null &
run=$!
trap 'kill $run 2>/dev/null || true' EXIT
result=failed
while IFS= read -r line; do
  case "$line" in
    *"All tests passed"*) result=done; break ;;
    *"Some tests failed"*|*"Error launching"*|*"Lost connection"*) break ;;
    *"VIDEO "*) echo "${line##*VIDEO }" ;;
  esac
done < <(tail -n +1 -F "$log")
sleep 3
if [ "$result" != done ] || grep -q "EXCEPTION CAUGHT" "$log"; then
  grep -m1 -A14 "EXCEPTION CAUGHT" "$log" >&2 || tail -20 "$log" >&2
  echo "The walk did not finish. See $log" >&2
  exit 1
fi
echo "Walk done. Stop the recording, copy it to the Mac, then:"
echo "  fjelia/scripts/website-videos.sh --cut RECORDING.mov"
