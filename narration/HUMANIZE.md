# Making narration stop sounding AI

Most "AI-ish" narration is not a voice problem. It is a *script* problem that the
voice then faithfully reproduces. Fix the writing first; re-synthesize second.

## The four tells

**1. Every sentence is the same length.**
Synthetic-sounding copy runs 12–18 words per sentence, forever. Human speech is
ragged: a nine-word sentence, then a three-word one, then something that runs on
a bit longer than it strictly needs to.

> Flat: "The Earth rotates at approximately 1,037 miles per hour at the equator.
> This rotation is responsible for the cycle of day and night."
>
> Ragged: "At the equator you're moving a thousand miles an hour. Right now.
> That's the spin that gives us day and night."

**2. Nothing is ever claimed outright.**
"Approximately," "is considered to be," "plays a significant role in," "one of
the most." Hedges are the strongest single tell. Cut them and state the thing.

**3. Sentences open with connective throat-clearing.**
"Additionally," "Moreover," "However, it is important to note that,"
"In conclusion." Human narration starts on the noun or the verb. Delete the
opener and the sentence almost always improves.

**4. No contractions, no fragments, no asides.**
"It is" instead of "it's." Zero sentence fragments. Nobody interrupts themselves.
Real narration does all three constantly.

## Rewrite pass

Run the script through these in order:

1. Read it out loud. Every place you run out of breath or stumble, cut or split.
2. Delete all of: *additionally, moreover, furthermore, in conclusion, it is
   important to note, when it comes to, plays a role in, serves as a.*
3. Contract everything a person would contract — it's, that's, you're, doesn't.
4. Force sentence-length variance: for every three sentences, at least one under
   six words and one over twenty.
5. Add two or three fragments. "Ten thousand kilometres. Straight down."
6. Replace abstract nouns with verbs. "Causes the formation of" → "forms."
7. Speak *to* one person. "You" beats "we" beats "one."
8. Round the numbers the way people say them. "1,037 mph" → "about a thousand
   miles an hour."
9. Kill the summary ending. Human scripts end on the last interesting fact, not
   on a recap of what was just said.

## Delivery settings

If you are re-synthesizing rather than recording:

- **Speed 0.92–0.96.** Default TTS rate is subtly too fast and too even.
- **Add punctuation for breath.** Commas and em-dashes are pacing instructions.
  A period where you want a real stop; an ellipsis where you want a beat.
- **Stability low-to-mid** (ElevenLabs ~0.35–0.45). High stability is what makes
  a voice sound like a kiosk.
- **Never one take for the whole script.** Synthesize per paragraph and reassemble
  with varied gaps (250–600 ms). Uniform gaps read as machine.
- **Leave in one imperfection.** A breath before a big line does more for realism
  than any model setting.

A recorded human take on a $60 mic beats a perfect synthetic take. If that is an
option at all, take it.

## Checklist before render

- [ ] No sentence opens with a connective adverb
- [ ] Contractions throughout
- [ ] At least two fragments
- [ ] Longest and shortest sentence differ by 15+ words
- [ ] Zero instances of "it is important to"
- [ ] Numbers spoken the way people say them
- [ ] Ends on a fact, not a summary
