cask "chroma-audio-au-suite" do
  version "2026.12.30"
  sha256 "b973b607554dded8a496d931569962a252dbf997e5021b42e8c28d3b10e6b78b"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaAudio_macOS_Universal_AU_Suite.dmg",
      verified: "github.com/haidood/chroma-release/"
  name "Chroma Audio Universal AU Suite"
  desc "20 Universal macOS Audio Unit v2 instruments and effects (Apple Silicon + Intel)"
  homepage "https://haidood.github.io/chroma-release/"

  conflicts_with cask: [
    "chroma-27",
    "chroma-mirror",
    "chroma-shave",
    "chroma-transient-shaper",
    "chroma-widener",
  ]
  depends_on macos: ">= :big_sur"

  artifact "Chroma27.component",
           target: "/Library/Audio/Plug-Ins/Components/Chroma27.component"
  artifact "ChromaComp.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaComp.component"
  artifact "ChromaDarkHeart.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDarkHeart.component"
  artifact "ChromaDeep.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDeep.component"
  artifact "ChromaDelay.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDelay.component"
  artifact "ChromaDrive.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDrive.component"
  artifact "ChromaEQ.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaEQ.component"
  artifact "ChromaFhaser.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaFhaser.component"
  artifact "ChromaMaster.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaMaster.component"
  artifact "ChromaMirror.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaMirror.component"
  artifact "ChromaPolygonal.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaPolygonal.component"
  artifact "ChromaPulse.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaPulse.component"
  artifact "ChromaShave.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaShave.component"
  artifact "ChromaVerb.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVerb.component"
  artifact "ChromaVoice.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVoice.component"
  artifact "ChromaVoiceFX.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVoiceFX.component"
  artifact "ChromaWidener.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaWidener.component"

  caveats <<~'EOS'
    Chroma Audio AU Suite binaries are unsigned (ad-hoc signed) indie C++ universal
    builds (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-audio-au-suite

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/Chroma*.component

    Then reopen Logic Pro / GarageBand / Ableton Live and rescan Audio Units.
    If new units do not appear immediately, run:
      killall -9 AudioComponentRegistrar

    ChromaWidener, Chroma27, ChromaMirror, and ChromaShave are free forever; paid
    suite plugins include unrestricted 14-day trials:
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
