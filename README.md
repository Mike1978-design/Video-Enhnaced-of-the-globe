# Video-Enhnaced-of-the-globe

Tooling for enhancing a vertical short and fixing narration that reads as
machine-generated.

## Contents

| Path | What it does |
| --- | --- |
| `narration/HUMANIZE.md` | Why TTS narration sounds AI, and the rewrite pass that fixes it |
| `scripts/enhance_video.sh` | ffmpeg pipeline: voice cleanup, picture lift, Shorts-spec render |

## Enhancing the video

```bash
./scripts/enhance_video.sh input.mp4 output.mp4          # voice + picture
./scripts/enhance_video.sh input.mp4 output.mp4 bed.mp3  # + ducked music bed
```

Output is 1080x1920, H.264 CRF 19, audio normalized to -14 LUFS so YouTube
does not turn it down after upload. With a music track supplied, the bed is
sidechained off the narration and ducks automatically.

## Fixing the narration

Read `narration/HUMANIZE.md`. The short version: the voice model is usually not
the problem — hedges, uniform sentence length, and connective throat-clearing
are. Rewrite the script, then re-synthesize per paragraph rather than in one
pass.
