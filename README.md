# Seizo

Seizo makes YouTube Shorts on your own PC from a one-line topic. Claude writes an original script and draws a scene for every line. Local models speak it and time the captions, and FFmpeg renders a 1080x1920, 60 fps video.

![Scenes from the example Short](docs/office-story.jpg)

Everything except the Claude requests runs on your machine. Nothing is uploaded to YouTube: you get a video file and a metadata file, and you decide what to do with them.

## What you need

| | Tested on | Notes |
|---|---|---|
| System | Windows 11 | The code has Linux and macOS branches, but nobody has run them. `setup.ps1` is for Windows. |
| Graphics card | Nvidia RTX 5080, 16 GB | The default narrator needs an Nvidia card with CUDA. Other cards are untested, and less than 16 GB may not be enough. |
| Without an Nvidia card | not tested | Kokoro voices (`--voice am_michael`), Whisper and the renderer can fall back to the CPU, slowly. |
| Memory and disk | 32 GB RAM | Leave about 30 GB of disk for two Python environments and the voice models. |
| Claude | Pro plan, or an API key | See [Claude login and cost](#claude-login-and-cost). |

## Install (Windows, PowerShell)

```powershell
winget install astral-sh.uv
winget install Gyan.FFmpeg
```

Open a new terminal in this folder so both are on PATH, then:

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1
```

This creates two Python 3.12 environments inside the folder: `.venv` for the pipeline and `.venv-narrator` for the narrator, whose model needs an older library. Add `-SkipNarrator` if you only want Kokoro voices. The voice models are downloaded from Hugging Face the first time they are used.

## Check that it works

Neither step uses Claude.

```powershell
.venv\Scripts\python tests\smoke_render.py
```

Then build the example Short from its finished script and voice:

```powershell
Copy-Item -Recurse examples\office-story output\example
.venv\Scripts\python scripts\render_scenes.py --run-id example
.venv\Scripts\python scripts\make_music.py --run-id example
.venv\Scripts\python scripts\run.py --run-id example --start-at render
```

The video is `output\example\final.mp4`.

## Claude login and cost

Check your login. If you are not signed in, this prints the command to run:

```powershell
.venv\Scripts\python scripts\script_gen.py --check-login
```

- **Your own Claude plan.** You sign in through Claude Code itself. Seizo never sees, stores or shares your login. Each video makes several requests that count toward your plan's limits, and Seizo stops rather than continue on paid usage credits.
- **Your own API key.** Set `ANTHROPIC_API_KEY` and `SEIZO_USE_API_KEY=1`. Requests are then billed per token. Without the second variable Seizo ignores the key, so it cannot bill you by accident.

Which one may you use? As of December 2026, [Anthropic's rules](https://code.claude.com/docs/en/legal-and-compliance) describe plan logins as being for ordinary, individual use of Claude Code and the Agent SDK. They tell developers who build products or services to use API keys, and they do not allow an app to offer Claude login or to route other people's requests through a plan. So a plan login is for running Seizo yourself, for your own videos. If you turn Seizo into a service or product for others, use an API key. This is a reading of the rules, not legal advice, and they can change.

Seizo is an independent project. It is not made or endorsed by Anthropic.

## Make a video

```powershell
.venv\Scripts\python scripts\run.py --mode story --topic "the night porter nobody noticed"
```

Modes: `biography`, `gaming_secrets`, `anime_what_if`, `micro_horror`, `story`.

| Stage | What runs | Writes to `output/<run_id>/` |
|---|---|---|
| `script` | `script_gen.py` | `script.json`, `review.json` |
| `voice` | `qwen_voice.py` (3 takes), `voice_and_subs.py` (picks the best) | `takes/`, `voice.wav`, `words.json`, `captions.ass` |
| `scenes` | `scene_plan.py`, `render_scenes.py`, `make_music.py` | `scenes.js`, `scenes.json`, `scenes_stills/sheet.jpg`, `scenes.mp4`, `music.wav` |
| `render` | `render.py` | `final.mp4`, `metadata.json` |

**Check `review.json` before you upload.** It lists the factual claims in the script with their sources. Nobody has verified them.

The commands below leave out `.venv\Scripts\python` in front of each script.

- **Redo from a stage:** `scripts\run.py --run-id ID --start-at scenes`
- **Change the pictures in plain words:** `scripts\scene_plan.py --run-id ID --note "make the van red"`, then `scripts\render_scenes.py --run-id ID`, then `scripts\run.py --run-id ID --start-at render`
- **Pick another take by ear:** `scripts\voice_and_subs.py --run-id ID --voice-file output\ID\takes\narrator_2.wav`. The timing changes, so run `render_scenes.py` and `make_music.py` again before the render.
- **Use a Kokoro voice:** add `--voice am_michael`
- **Use gameplay in the background:** add `--look gameplay --gameplay my_folder`

A script that still breaks the writing rules is saved as `script.rejected.json` and the run stops. Options `run.py` does not know go to the script stage.

## Your own script, with several characters

Put the lines, the cast, the pauses and the sound cues in `output/<run_id>/dialogue.json`. [`examples/two-voices/dialogue.json`](examples/two-voices/dialogue.json) is a short example. Each line is recorded as its own clip, in a voice invented from the character's description, and placed with the exact silence you give it.

```powershell
.venv-narrator\Scripts\python scripts\cast_voices.py --run-id ID
.venv\Scripts\python scripts\dialogue.py --run-id ID
```

- **Use another take of a line:** `dialogue.py --run-id ID --take 2=3` uses take 3 of line 2. Lines count from 0, and the takes are in `output/ID/lines/`.
- **Then:** `scene_plan.py`, `render_scenes.py` and `make_music.py`, and finish with `run.py --run-id ID --start-at render`.

## Media you supply

| Folder | Content |
|---|---|
| `assets/gameplay/` | Clips of any size, ideally several minutes long and SDR. Subfolders work as categories. Only for `--look gameplay`. |
| `assets/music/` | Background tracks for gameplay videos. Optional. |
| `assets/sfx/` | Sound effects, matched by the start of their name. The included ones were generated for this project. |

Git ignores your gameplay, music and output. Use only material you have the rights to, and describe invented voices rather than cloning a real person's.

## The look and the voice

Claude draws new scenes from `assets/scenes/STYLE.md` and `assets/scenes/scenes.js`, so change those with care. The narrator is an invented voice, kept in `references/dry-narrator/`. To use another, point `scripts\qwen_voice.py --narrator` at a similar folder.

`REFERENCES.md` lists the public Shorts whose pacing was studied for the script formats. None of their wording is used.

## Renderer notes

- Each file is checked for size, frame rate, duration and loudness (-14 LUFS), and a failed check never replaces an earlier `final.mp4`.
- `whoosh` cues also zoom the picture 8% for about half a second. `--no-punch` turns that off.
- NVENC is used when it works, otherwise libx264. `--encoder nvenc` fails instead of falling back.
- `metadata.json` records the seed. The same `--seed` and media give the same render.

## Tests

```powershell
.venv\Scripts\python -m pip install -r requirements\dev.txt
.venv\Scripts\python -m pytest tests
```

They need no Claude login, GPU or models.

## Licenses

The font, voice models and libraries have their own licenses, listed in [THIRD_PARTY.md](THIRD_PARTY.md).
