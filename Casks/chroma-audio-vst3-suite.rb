cask "chroma-audio-vst3-suite" do
  version "2026.12.30"
  sha256 "a54f75b9499e62e936b0939ca02b0805d80ec3de28f3d98fdabe82f77788b678"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaAudio_macOS_Universal_VST3_Suite.dmg",
      verified: "github.com/haidood/chroma-release/"
  name "Chroma Audio Universal VST3 Suite"
  desc "19 Universal macOS VST3 instruments and effects (Apple Silicon + Intel)"
  homepage "https://haidood.github.io/chroma-release/"

  conflicts_with cask: [
    "chroma-27",
    "chroma-mirror",
    "chroma-shave",
    "chroma-transient-shaper",
    "chroma-widener",
  ]
  depends_on macos: ">= :big_sur"

  artifact "Chroma27.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/Chroma27.vst3"
  artifact "ChromaComp.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaComp.vst3"
  artifact "ChromaDarkHeart.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDarkHeart.vst3"
  artifact "ChromaDeep.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDeep.vst3"
  artifact "ChromaDelay.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDelay.vst3"
  artifact "ChromaDrive.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDrive.vst3"
  artifact "ChromaEQ.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaEQ.vst3"
  artifact "ChromaFhaser.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaFhaser.vst3"
  artifact "ChromaMaster.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaMaster.vst3"
  artifact "ChromaMirror.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaMirror.vst3"
  artifact "ChromaPolygonal.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaPolygonal.vst3"
  artifact "ChromaPulse.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaPulse.vst3"
  artifact "ChromaShave.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaShave.vst3"
  artifact "ChromaVerb.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaVerb.vst3"
  artifact "ChromaVoice.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaVoice.vst3"
  artifact "ChromaWidener.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaWidener.vst3"

  caveats <<~'EOS'
    Chroma Audio VST3 Suite binaries are unsigned (ad-hoc signed) indie C++ universal
    builds (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-audio-vst3-suite

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/VST3/Chroma*.vst3

    Then reopen your DAW (Ableton Live, FL Studio, Cubase, REAPER, Studio One, Bitwig)
    and run a VST3 plugin rescan. Permanent 128-bit Steinberg FUIDs match Windows 1:1
    for cross-platform macOS and Windows project recall.

    ChromaWidener, Chroma27, ChromaMirror, and ChromaShave are free forever; paid
    suite plugins include unrestricted 14-day trials:
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
