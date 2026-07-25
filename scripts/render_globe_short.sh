#!/usr/bin/env bash
#
# Render the Charlotte globe short. Rebuilds the clipped desktop header as a
# clean mobile-legible title card, lifts the picture, and normalizes the
# narration to -14 LUFS.
#
#   ./scripts/render_globe_short.sh input.mp4 output.mp4
#
# The header overlay is timed to this specific cut: the globe scene fades to
# black at 16.25-16.70s and the end card fades in at 16.9s. Re-time the fade
# and the overlay `enable` in globe_short.filtergraph if the edit changes.

set -euo pipefail
IN="${1:?usage: render_globe_short.sh input.mp4 output.mp4}"
OUT="${2:?usage: render_globe_short.sh input.mp4 output.mp4}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

command -v ffmpeg >/dev/null || { echo "ffmpeg not found" >&2; exit 1; }

DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$IN")
tr -d '\n' < "$HERE/globe_short.filtergraph" > /tmp/_globe_fg.txt

ffmpeg -y -hide_banner -loglevel error -i "$IN" \
  -filter_complex_script /tmp/_globe_fg.txt \
  -map "[vout]" -map "[aout]" -t "$DUR" \
  -c:v libx264 -preset slow -crf 18 -profile:v high -level 4.1 \
  -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$OUT"

echo "wrote $OUT"
ffmpeg -hide_banner -i "$OUT" -af ebur128=framelog=quiet -f null - 2>&1 \
  | grep -E "I: |LRA: "
