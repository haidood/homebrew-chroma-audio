cask "chroma-audio-au-suite" do
  version "2026.12.29"
  sha256 "580462ac3868a5abd9d5a4dc89591bbc6ef8866256366f4f0eee00d94f61013c"

  url "https://chroma-cdn.chromaaudio.workers.dev/macos/ChromaAudio_macOS_Universal_AU_Suite.dmg",
      verified:   "chroma-cdn.chromaaudio.workers.dev/",
      user_agent: :fake
  name "Chroma Audio Universal AU Suite"
  desc "12 Universal macOS Audio Unit v2 instruments and effects (Apple Silicon + Intel)"
  homepage "https://haidood.github.io/chroma-release/"

  conflicts_with cask: "chroma-widener"
  depends_on macos: ">= :big_sur"

  artifact "ChromaComp.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaComp.component"
  artifact "ChromaDeep.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDeep.component"
  artifact "ChromaDelay.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDelay.component"
  artifact "ChromaDrive.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDrive.component"
  artifact "ChromaEQ.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaEQ.component"
  artifact "ChromaMaster.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaMaster.component"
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
    builds (Apple Silicon M1-M4 arm64 + Intel x86_64), verified by published SHA-256
    checksums at:
      https://chroma-cdn.chromaaudio.workers.dev/checksums.json

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-audio-au-suite

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/Chroma*.component

    Then reopen Logic Pro / GarageBand / Ableton Live and rescan Audio Units.
    If new units do not appear immediately, run:
      killall -9 AudioComponentRegistrar

    ChromaWidener is free forever; paid suite plugins include unrestricted 14-day trials:
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
