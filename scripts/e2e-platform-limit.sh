#!/usr/bin/env bash
# End-to-end test of the platform limits in multistream: ffmpeg plays OBS at 9000 kbps to
# a platform without a limit (as YouTube) and to "Twitch" (a local receiver, via
# DD_TWITCH_URL), neither with a bitrate of its own. YouTube gets OBS' stream as is, Twitch
# gets it re-encoded down to its 6000 kbps. Then OBS at 4000 kbps: Twitch gets it as is.
# Needs an ffmpeg with an H.264 encoder (DD_FFMPEG can point at one).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$ROOT/target/release/obs-dynamic-delay"
[ -x "$BIN" ] || [ -x "$BIN.exe" ] || cargo build --release --manifest-path "$ROOT/Cargo.toml"
WORK="$(mktemp -d)"
cd "$WORK"
export DD_TWITCH_URL="rtmp://127.0.0.1:1951/"

cat > test.toml <<'EOF'
listen = "127.0.0.1:1956"
upstream_url = "rtmp://127.0.0.1:1950/app"
delay_seconds = 3
http_listen = "127.0.0.1:8817"
udp_listen = "127.0.0.1:8818"

[features]
multistream = true

[[destinations]]
name = "Twitch"
url = "rtmp://127.0.0.1:1951/app"
key = "twkey"
EOF

TOKEN=""
status() { curl -fsS -H "x-dd-token: $TOKEN" http://127.0.0.1:8817/api/status; }
field() { status | python -c "import json,sys; print(json.load(sys.stdin)['outputs'][$1]['$2'])"; }
kbps() {
  ffprobe -v error -select_streams v -show_entries packet=pts_time,size -of csv=p=0 "$1" |
    awk -F, 'NR==1{a=$1} {b=$1; s+=$2} END{printf "%d", s*8/(b-a)/1000}'
}

# one stream from "OBS" at $1 kbps; outputs main$1.flv and twitch$1.flv
run() {
  ffmpeg -hide_banner -loglevel error -y -timeout 60 -listen 1 -i rtmp://127.0.0.1:1950/app/testkey -c copy "main$1.flv" > /dev/null 2>&1 &
  local R1=$!
  ffmpeg -hide_banner -loglevel error -y -timeout 60 -listen 1 -i rtmp://127.0.0.1:1951/app/twkey -c copy "twitch$1.flv" > /dev/null 2>&1 &
  local R2=$!
  sleep 1
  "$BIN" test.toml > "relay$1.log" 2>&1 &
  local RELAY=$!
  sleep 1
  TOKEN="$(sed -n 's/^api_token = "\(.*\)"/\1/p' test.toml)"
  ffmpeg -hide_banner -loglevel error -re \
    -f lavfi -i "testsrc2=size=1280x720:rate=30,noise=alls=40:allf=t" -f lavfi -i sine=frequency=440:sample_rate=48000 \
    -c:v libx264 -preset veryfast -g 60 -b:v "$1k" -maxrate "$1k" -bufsize "$(( $1 * 2 ))k" -c:a aac -t 25 \
    -f flv rtmp://127.0.0.1:1956/live/testkey &
  local SRC=$!
  sleep 15
  ENC="$(field 1 encoder)"; CAP="$(field 1 video_kbps)"; MAINENC="$(field 0 encoder)"
  wait $SRC
  sleep 5
  kill $RELAY; wait $R1 $R2 || true
  for f in "main$1.flv" "twitch$1.flv"; do
    ERRORS="$(ffmpeg -v error -i "$f" -fps_mode passthrough -enc_time_base 1:1000 -f null - 2>&1 || true)"
    [ -z "$ERRORS" ] || { echo "FAIL: decode errors in $f:"; echo "$ERRORS"; exit 1; }
  done
  echo "OBS at $1 kbps: main $(kbps "main$1.flv") kbps, Twitch $(kbps "twitch$1.flv") kbps, Twitch encoder '${ENC}' at ${CAP}, main encoder '${MAINENC}'"
}

run 9000
[ -n "$ENC" ] && [ "$CAP" = 6000 ] || { echo "FAIL: Twitch should be re-encoded at 6000"; cat relay9000.log; exit 1; }
[ -z "$MAINENC" ] || { echo "FAIL: the main destination should get OBS' stream as is"; exit 1; }
[ "$(kbps main9000.flv)" -gt 7000 ] || { echo "FAIL: main should be ~9000 kbps"; exit 1; }
[ "$(kbps twitch9000.flv)" -lt 6600 ] || { echo "FAIL: Twitch should be at most ~6000 kbps"; exit 1; }

run 4000
[ -z "$ENC" ] || { echo "FAIL: Twitch should get OBS' 4000 kbps as is"; cat relay4000.log; exit 1; }
echo "OK (work dir: $WORK)"
