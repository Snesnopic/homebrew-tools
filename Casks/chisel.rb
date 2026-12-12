cask "chisel" do
  version "1.1.0"
  sha256 "ca86d0b14f15cc72bf4887d8c69ba077e1b21f32980a0e28e91324926c6cf468"

  url "https://github.com/Snesnopic/ChiselSwift/releases/download/v#{version}/Chisel-#{version}.zip"
  name "Chisel"
  desc "Lossless file optimizer with a native interface"
  homepage "https://github.com/Snesnopic/ChiselSwift"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "snesnopic/tools/chsl"
  depends_on macos: :sonoma

  app "Chisel.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Chisel.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.snesnopic.chiselswift.plist",
    "~/Library/Saved Application State/com.snesnopic.chiselswift.savedState",
  ]

  caveats <<~EOS
    Chisel is not notarized by Apple. This cask removes the quarantine flag so macOS lets it open.
  EOS
end
