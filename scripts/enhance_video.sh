#!/usr/bin/env bash
#
# Enhance a vertical short: clean up narration audio, lift the picture,
# and render to YouTube Shorts spec (1080x1920, -14 LUFS).
#
#   ./scripts/enhance_video.sh input.mp4 output.mp4 [music.mp3]
#
# Requires ffmpeg with libmp3lame and the loudnorm/afftdn filters (any
# reasonably current build).

set -euo pipefail

IN="${1:?usage: enhance_video.sh input.mp4 output.mp4 [music.mp3]}"
OUT="${2:?usage: enhance_video.sh input.mp4 output.mp4 [music.mp3]}"
MUSIC="${3:-}"

command -v ffmpeg >/dev/null || { echo "ffmpeg not found" >&2; exit 1; }
[ -f "$IN" ] || { echo "no such file: $IN" >&2; exit 1; }

# --- audio chain -------------------------------------------------------------
# highpass 90    drop rumble and handling noise below the voice
# afftdn         spectral denoise (room tone, fan, hiss)
# deesser        tame sibilance, which TTS overdoes badly
# acompressor    even out level so quiet lines carry on a phone speaker
# equalizer      +2dB presence at 3.2kHz for intelligibility; -2dB mud at 300Hz
# loudnorm       YouTube normalizes to about -14 LUFS; hit it ourselves so
#                nothing gets turned down after upload
VOICE_CHAIN="highpass=f=90,\
afftdn=nr=12:nf=-28,\
deesser=i=0.4,\
equalizer=f=300:t=q:w=1.2:g=-2,\
equalizer=f=3200:t=q:w=1.5:g=2,\
acompressor=threshold=-18dB:ratio=3:attack=8:release=180:makeup=2,\
loudnorm=I=-14:TP=-1.5:LRA=11"

# --- video chain -------------------------------------------------------------
# scale/crop     fill 1080x1920 without letterboxing, whatever comes in
# eq             gentle contrast and saturation lift; phones eat flat footage
# unsharp        light sharpen, tuned to not crunch faces
VIDEO_CHAIN="scale=1080:1920:force_original_aspect_ratio=increase,\
crop=1080:1920,\
eq=contrast=1.06:saturation=1.10:gamma=0.98,\
unsharp=5:5:0.6:5:5:0.0,\
format=yuv420p"

if [ -n "$MUSIC" ]; then
  [ -f "$MUSIC" ] || { echo "no such file: $MUSIC" >&2; exit 1; }
  # Sidechain the music off the voice so it ducks under narration
  # automatically instead of fighting it at a fixed level.
  ffmpeg -y -i "$IN" -stream_loop -1 -i "$MUSIC" \
    -filter_complex "\
      [0:a]${VOICE_CHAIN},asplit=2[voice][key];\
      [1:a]volume=-18dB[bed];\
      [bed][key]sidechaincompress=threshold=0.02:ratio=8:attack=20:release=400[duck];\
      [voice][duck]amix=inputs=2:duration=first:dropout_transition=0,\
        alimiter=limit=0.95[aout];\
      [0:v]${VIDEO_CHAIN}[vout]" \
    -map "[vout]" -map "[aout]" \
    -c:v libx264 -preset slow -crf 19 -profile:v high -level 4.1 \
    -c:a aac -b:a 192k -ar 48000 \
    -movflags +faststart -shortest "$OUT"
else
  ffmpeg -y -i "$IN" \
    -vf "$VIDEO_CHAIN" -af "$VOICE_CHAIN" \
    -c:v libx264 -preset slow -crf 19 -profile:v high -level 4.1 \
    -c:a aac -b:a 192k -ar 48000 \
    -movflags +faststart "$OUT"
fi

echo "wrote $OUT"
ffmpeg -hide_banner -i "$OUT" -af ebur128=framelog=quiet -f null - 2>&1 \
  | tail -12
