# Editing this short in DaVinci Resolve

## The overflow problem

Symptom: the export is correctly 1080x1920, but the picture inside is blown up —
text clipped off both edges, captions pushed off the bottom.

The container is not the problem. Deliverable settings are right; the *timeline*
is scaling the clip roughly 2x before it gets there.

## Fix, in order

**1. Timeline resolution — set it on the timeline, not just the project.**

This is the step that catches people. Changing Project Settings does not
retroactively resize a timeline that already exists.

Right-click the timeline in the Media Pool → **Timelines → Timeline Settings** →
uncheck **"Use Project Settings"** → set Timeline Resolution to **1080 x 1920**.

If you would rather start clean: set Project Settings (Shift+9) → Master Settings
→ Timeline Resolution to 1080x1920 *first*, then create a new timeline and drop
the clip in.

**2. Timeline frame rate: 30.**

The export came out at 24 fps; the source is 30. On a slowly rotating globe that
3:2 pulldown reads as judder. Frame rate cannot be changed after a timeline has
clips in it — this is another reason to set it before creating the timeline.

**3. Image scaling.**

Project Settings → **Image Scaling** → Mismatched Resolution Files →
**"Scale entire image to fit."**

**4. Reset any manual zoom.**

Select the clip → Inspector → Transform → right-click **Zoom** → Reset. It should
read 1.000. Same for Position.

## Use the enhanced file as the source

The Resolve export was cut from the original recording, not the enhanced one —
the clipped desktop headline and the dense unreadable paragraph are both back,
and the rebuilt title card is gone.

Start from the enhanced render instead. It is already exactly 1080x1920 at 30 fps,
so in a correctly configured timeline it lands 1:1 with no scaling at all — which
sidesteps this entire class of problem.

Regenerate it any time with:

```bash
./scripts/render_globe_short.sh original.mp4 enhanced.mp4
```

## Export settings

Deliver page → Custom:

| Setting | Value |
| --- | --- |
| Format | MP4 |
| Codec | H.264 |
| Resolution | 1080 x 1920 |
| Frame rate | 30 |
| Quality | Restrict to ~8000 kb/s |
| Audio | AAC, 192 kb/s, 48 kHz |

Leave loudness normalization off in Resolve — the render script already lands the
mix at -14 LUFS, and a second normalization pass will fight it.
