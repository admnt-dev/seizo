# Third-party software, models and fonts

Only the font is stored in this repository. Everything else is downloaded by you, from its own publisher, when you install or first run Seizo. Licenses were checked on 24 December 2026. This lists the main parts, and each package brings further dependencies of its own.

| Part | Used for | License |
|---|---|---|
| [Anton](https://github.com/googlefonts/AntonFont) (included) | Captions and titles | SIL Open Font License 1.1, in [`assets/fonts/Anton-OFL.txt`](assets/fonts/Anton-OFL.txt). Keep that file with the font. |
| [Qwen3-TTS 1.7B Base](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-1.7B-Base) and [VoiceDesign](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-1.7B-VoiceDesign), `qwen-tts` | Narrator and character voices | Apache 2.0 |
| [Kokoro-82M](https://huggingface.co/hexgrad/Kokoro-82M), `kokoro`, `misaki` | Alternative voices | Apache 2.0 |
| `phonemizer-fork` and eSpeak NG, installed with Kokoro | Pronunciation | GPL 3.0 |
| [Whisper large-v3-turbo](https://huggingface.co/openai/whisper-large-v3-turbo), `faster-whisper`, `ctranslate2` | Word timing | MIT |
| `claude-agent-sdk` | Script and scene writing | MIT for the Python package. The Claude Code program inside it is covered by [Anthropic's terms](https://code.claude.com/docs/en/legal-and-compliance). |
| `torch` | Runs the models | BSD 3-Clause and others |
| `playwright` | Draws the scenes in a browser | Apache 2.0 |
| `av`, `soundfile` | Audio files | BSD 3-Clause |
| `yt-dlp` | Optional pacing study | Unlicense |
| [FFmpeg](https://ffmpeg.org/legal.html), installed separately | Rendering | LGPL or GPL, depending on the build. The Gyan.FFmpeg build is GPL 3.0. |

The background music and the sound effects are synthesized by code in this repository and use no outside recordings. The narrator sample in `references/dry-narrator/` and the voice in `examples/office-story/` were generated with Qwen3-TTS from written descriptions, not cloned from a real person.
