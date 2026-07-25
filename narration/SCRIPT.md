# Charlotte globe short — narration rewrite

## Original (transcribed from the burned-in captions)

> We built an interactive 3D map of twenty-one Charlotte neighborhoods.
> Spin the globe, tap a neighborhood, and see home prices, school ratings,
> and who actually lives there. Plus the South Carolina side most buyers skip.
> It's totally free at CLTRelocationGuide.com. Go find your neighborhood.

~49 words over 23.9s.

## Why it reads as synthetic

Measured off the source audio:

| Signal | Source | Human range | Read |
| --- | --- | --- | --- |
| Loudness range (LRA) | 6.1 LU | 8–12 LU | Narrow — flat, unemphasized delivery |
| Integrated loudness | −21.5 LUFS | −14 LUFS | 7.5 dB under platform target |
| Mid-sentence pauses | 0.12–0.37s | 0.1–0.8s | Tightly clustered = metronomic |

The pauses are the giveaway. Every within-sentence break lands in a quarter-second
band. Human narration varies pause length by where the *meaning* breaks, not evenly.

In the writing:

1. **The open is about you, not the viewer.** "We built an…" spends the most
   valuable two seconds of a Short on your process. Nobody scrolling cares yet.
2. **Triadic list cadence.** "Spin the globe, tap a neighborhood, and see…"
   followed immediately by "prices, school ratings, and who actually lives there."
   Two stacked three-part lists is the single most recognizable LLM rhythm.
3. **No sentence variance.** Four of the five sentences are compound. There is no
   short punch anywhere to break the meter.
4. **Nothing concrete.** "Twenty-one neighborhoods" is a count, not a fact. No
   price, no place name doing real work, no number that surprises.
5. **Generic close.** "Go find your neighborhood" is a line any product could end on.

## Rewrite — Option A (problem-first, recommended)

> Nobody moves to Charlotte. They move to South End. Or Fort Mill. Or NoDa.
>
> Different prices, different schools, totally different feel — and the maps
> everyone uses flatten all of that into one dot.
>
> So we mapped all twenty-one. In 3D.
>
> Spin it. Tap one. You'll see what a house actually costs, how the schools rate,
> and who your neighbors would be.
>
> Including the South Carolina side — where the tax bill drops and most buyers
> never think to look.
>
> Free. CLTRelocationGuide.com.

## Rewrite — Option B (direct address)

> Moving to Charlotte? Here's the mistake almost everyone makes.
>
> They pick the city, then figure out the neighborhood after they've signed.
>
> Twenty-one neighborhoods here. The gap between them is bigger than you think —
> in price, in schools, in whether you'd actually want to live there.
>
> So spin this. Tap one. It's all there.
>
> Even the South Carolina side, which is where the tax math gets interesting.
>
> CLTRelocationGuide.com. It's free.

## What changed and why

- **Opens on the viewer's problem**, not your build. The first line has to earn
  the second.
- **Sentence lengths now run 2 to 22 words.** Read either aloud — you can hear
  where it speeds up and where it stops.
- **The stacked lists are broken up.** "Spin it. Tap one." as fragments, then one
  longer payoff sentence.
- **The SC line got a reason.** "Where the tax bill drops" gives a *why* instead
  of just asserting people skip it.
- **Ends on the URL**, which is the actual goal, not on a soft imperative.

> One thing to check: both versions imply lower SC taxes without a number. If you
> want to name a figure or a commute time, put a real one in — an invented
> specific is worse than none. I don't have your data, so I left it qualitative.

## Delivery

**Record it yourself if you possibly can.** A real take on a $60 mic beats any
synthetic voice, and this script is written to be spoken, not generated.

If you're re-synthesizing:

- Rate ~0.94. The current read is fractionally too fast and far too even.
- **Synthesize per paragraph, not in one pass**, then assemble with deliberately
  uneven gaps: 250 ms inside a thought, 500–700 ms at the blank lines above.
  Uniform gaps are what the measurement above caught.
- Stability low-to-mid (ElevenLabs ~0.35–0.45). High stability produces exactly
  the 6.1 LU flatness in the table.
- Let it breathe before "Including the South Carolina side" / "Even the South
  Carolina side." That's the turn in the script.
- Target −14 LUFS on the final mix; `scripts/enhance_video.sh` handles that.

## Captions

The burned-in captions break mid-phrase ("MAP OF TWENTY-ONE" / "CHARLOTTE
NEIGHBORHOODS."). Re-cut them on clause boundaries so each card is a readable
unit — it measurably helps retention on muted playback, which is most of it.
