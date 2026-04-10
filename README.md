# homebrew-voicecli

Homebrew tap for [voicecli](https://github.com/acwilan/voicecli) — macOS native voice CLI.

## Installation

```bash
brew tap acwilan/voicecli
brew install voicecli
```

## Usage

See the [voicecli repository](https://github.com/acwilan/voicecli) for full documentation.

Quick start:
```bash
# Transcribe audio
voicecli transcribe /path/to/audio.m4a

# Text to speech
voicecli speak "Hello world"

# List available voices
voicecli voices
```

## Updating

```bash
brew update
brew upgrade voicecli
```

## Uninstalling

```bash
brew uninstall voicecli
brew untap acwilan/voicecli
```
