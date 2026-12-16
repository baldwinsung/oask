<p align="center">
  <img src="screenshots/banner.png" alt="oask: ask your local model, from the terminal" width="100%">
</p>

<p align="center">
  <b>Ask your local model, from the terminal.</b><br>
  A small client for <a href="https://ollama.com">Ollama</a>: ask a question, pipe a file in, or test how fast your server is.
</p>

<p align="center">
  <img alt="Python 3" src="https://img.shields.io/badge/python-3-3776AB?logo=python&logoColor=white">
  <img alt="macOS and Linux" src="https://img.shields.io/badge/macOS%20%2B%20Linux-supported-555555">
  <img alt="No dependencies" src="https://img.shields.io/badge/dependencies-none-brightgreen">
  <img alt="MIT license" src="https://img.shields.io/badge/license-MIT-yellow">
  <a href="https://claude.com/claude-code"><img alt="Built with Claude Code" src="https://img.shields.io/badge/built%20with-Claude%20Code-D97757?logo=claude&logoColor=white"></a>
</p>

<p align="center">
  <img src="screenshots/oask.png" width="700" alt="oask --test and a question">
</p>

<p align="center"><sub>Illustration.</sub></p>

## Install

```sh
mkdir -p ~/bin
curl -fsSL https://raw.githubusercontent.com/baldwinsung/oask/main/oask -o ~/bin/oask
chmod +x ~/bin/oask
```

It is one Python 3 file using only the standard library. Need a server? [mac-ollama-setup](https://github.com/baldwinsung/mac-ollama-setup) sets one up on a Mac and installs `oask` for you.

## Use

| Command | What it does |
|---|---|
| `oask "question"` | ask the default model |
| `oask -m gemma3:12b "question"` | pick a model |
| `cat notes.txt \| oask "summarize"` | send a file with the question |
| `oask --test` | is the server up, which models, how fast |
| `oask --bench` | tokens/s for every installed model |
| `oask --list` | installed models |

Each question stands alone: there is no chat history.

## Long input

Ollama silently drops text that does not fit its context window, which is often only 4096 tokens. For long input `oask` asks for a bigger one, up to 16384 tokens, and warns you if the text may still not fit. Set `OASK_MAX_CTX` to change the limit. A bigger window uses more memory and is slower.

## A server on another machine

```sh
oask --set-url http://my-mac.local:11434
```

The first of these wins: `--url`, `$OASK_URL`, the saved address (`~/.config/oask/url`), `$OLLAMA_HOST`, `http://127.0.0.1:11434`.

Ollama has no password, so only open it to a network you trust. `oask` ignores proxy settings and talks to the server directly.

## Disclaimer

Written by Claude (Anthropic) in Claude Code. Provided as is, without warranty. Not affiliated with Ollama. Models can be wrong: check what matters.

## License

[MIT](LICENSE)
