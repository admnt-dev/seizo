# Reference Shorts

What each example does, and what `scripts/script_modes.py` takes from it. Read on 2026-12-24 from
YouTube's own automatic captions. View counts are from the same day. Rates are approximate.

| Video | Length | Views | Structure | Used in |
|---|---|---|---|---|
| [The story of GabeN!](https://www.youtube.com/shorts/T-JtYbveDxY) | 148s | 480k | Year, then a present-tense command. Name held back to the end, then a contrast with rivals | `biography` |
| [Franklin and the real Chop](https://www.youtube.com/shorts/vGLq5CG929o) | 49s | 5.7M | Interview clip: a what-could-have-been question, then a scared-on-set story | `gaming_secrets`, loosely |
| [Games you can beat in 5 minutes](https://www.youtube.com/shorts/RjHLAcTjm20) | 68s | 6.7M | Claim, normal behaviour, "crazy part" turn at about 27s, reward last | `gaming_secrets` |
| [What if Gabi never shot Eren](https://www.youtube.com/shorts/jqz0PjdyK6g) | 60s | 911k | Hypothetical, canon recap, turn at about 18s, objection, verdict. About 189 words a minute | `anime_what_if` |
| [He died 9 days ago](https://www.youtube.com/shorts/HHVevPdN3fo) | 26s | 41 | Contradiction, instrument readings, own voice on the radio, question ending. About 168 words a minute | `micro_horror` |
| [Los answers food questions](https://www.youtube.com/shorts/FcLuhmkbD-E) | 58s | 37k | Unscripted: quick question, wrong answer, reaction | the VOD peak finder |
| [Spotting meaningless AI writing](https://www.youtube.com/shorts/64Mt4rJxxjk) | 16s | 37k | Ask "what does that mean?" of each line | the critic prompt |
| [GTA meme](https://www.youtube.com/shorts/bW6Hsipxe_8) | 5s | 8.6k | Not read: it has no captions | nothing |

- Only two of these fall in the 40 to 50 second target or near it. The biography example packs about
  25 events into 148 seconds, so the `biography` mode picks 8 to 10.

`python scripts/fetch_refs.py` repeats the measurements with yt-dlp and accepts more links.
