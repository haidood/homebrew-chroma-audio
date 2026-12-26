# homebrew-chroma-audio

Official [Homebrew](https://brew.sh) Cask tap for **Chroma Audio**: Universal macOS Audio Unit v2 (AUv2) and Steinberg VST3 plugins built natively in C++ for Apple Silicon (M1-M4 `arm64`) and Intel (`x86_64`), with zero signup, zero subscriptions, and zero hardware dongles.

## Quick Install

Install the permanently free **ChromaWidener** (Universal AUv2 + VST3):

```bash
brew tap haidood/chroma-audio && brew install --cask --no-quarantine chroma-widener
```

Install the full **Universal Audio Unit v2 Suite** (12 `.component` bundles for Logic Pro, GarageBand, Ableton Live, Studio One, and REAPER):

```bash
brew tap haidood/chroma-audio && brew install --cask --no-quarantine chroma-audio-au-suite
```

Install the full **Universal VST3 Suite** (11 `.vst3` bundles for Ableton Live, FL Studio, Cubase, REAPER, Studio One, and Bitwig):

```bash
brew tap haidood/chroma-audio && brew install --cask --no-quarantine chroma-audio-vst3-suite
```

You can install `chroma-audio-au-suite` and `chroma-audio-vst3-suite` side by side. Both full suites already include `ChromaWidener` (so uninstall `chroma-widener` first if upgrading to a suite cask).

## Casks Included

| Cask | Version | Format & Install Path | Included Plugins |
| - | - | - | - |
| `chroma-widener` | `3.1.0` | AUv2 (`/Library/Audio/Plug-Ins/Components/`) + VST3 (`/Library/Audio/Plug-Ins/VST3/`) | `ChromaWidener` (Free Forever, comb-free stereo widener, binaural room depth, side air, 48 dB/oct mono sub anchor, 32 presets) |
| `chroma-audio-au-suite` | `2026.12.29` | AUv2 (`/Library/Audio/Plug-Ins/Components/`) | 12 AUv2 components: `ChromaComp`, `ChromaDeep`, `ChromaDelay`, `ChromaDrive`, `ChromaEQ`, `ChromaMaster`, `ChromaPulse`, `ChromaShave`, `ChromaVerb`, `ChromaVoice`, `ChromaVoiceFX`, `ChromaWidener` |
| `chroma-audio-vst3-suite` | `2026.12.29` | VST3 (`/Library/Audio/Plug-Ins/VST3/`) | 11 VST3 bundles: `ChromaComp`, `ChromaDeep`, `ChromaDelay`, `ChromaDrive`, `ChromaEQ`, `ChromaMaster`, `ChromaPulse`, `ChromaShave`, `ChromaVerb`, `ChromaVoice`, `ChromaWidener` |

## Unsigned Indie Builds, Gatekeeper & SHA-256 Verification

Chroma Audio macOS binaries are unsigned (ad-hoc signed, not Apple Developer notarized) indie native C++ universal builds (macOS 11 Big Sur or newer). Every cask pins the exact SHA-256 checksum matching the published manifest at:

`https://chroma-cdn.chromaaudio.workers.dev/checksums.json`

Passing `--no-quarantine` prevents macOS Gatekeeper from flagging the installed plugin bundles. If you installed without `--no-quarantine`, clear quarantine attributes manually:

```bash
sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/Chroma*.component
sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/VST3/Chroma*.vst3
```

If Logic Pro or GarageBand does not detect newly installed Audio Units right away, refresh the macOS AU cache:

```bash
killall -9 AudioComponentRegistrar
```

## Licensing and Suite Overview

All Chroma Audio licenses are perpetual offline `CHRM-V2` keys valid on up to 3 macOS or Windows workstations, with zero subscriptions, zero iLok, unrestricted 14-day zero-signup trials, and a 14-day money-back guarantee:

- **Free Forever**: `ChromaWidener` (Universal macOS AUv2 + VST3 and Windows 64-bit VST3/VST2) plus 4 more free Win64 plugins and Chroma Pocket: https://haidood.github.io/chroma-release/free-vst-plugins/
- **Indie Mix Pack (`$5` one-time)**: `ChromaComp` + `ChromaDelay` + `ChromaVerb` + 15.97 MB Holiday WAV/MIDI Pack: https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
- **Complete 38-Plugin Win64 + macOS Suite (`$15` one-time)**: All 26 Windows 64-bit and 12 Universal macOS plugins: https://chroma-cdn.chromaaudio.workers.dev/buy

## Links

- **Official Catalog & WebAudio A/B Demos**: https://haidood.github.io/chroma-release/
- **Windows Scoop Bucket**: https://github.com/haidood/scoop-chroma-audio
- **GitHub Releases**: https://github.com/haidood/chroma-release/releases
- **Studio Discord & Support**: https://discord.gg/PkSZBJ6uTU
