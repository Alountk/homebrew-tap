cask "opencrown" do
  version "1.4.1-mac.1"
  sha256 "9a44b22239850453b8440672ab554a16c961046c44c006a65c1bb37fcd00f469"

  url "https://github.com/Alountk/OpenCrown-MAC/releases/download/v#{version}/OpenCrown-#{version}-macos-arm64.zip"
  name "OpenCrown"
  desc "Native Apple Silicon port that runs your own copy of the game"
  homepage "https://github.com/Alountk/OpenCrown-MAC"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on formula: "cmake"
  depends_on macos: :sonoma

  app "OpenCrown.app"

  caveats <<~EOS
    OpenCrown is not notarized by Apple. The first time you open it, macOS blocks it:
    on macOS 15 and later, open System Settings > Privacy & Security and click "Open Anyway";
    on macOS 14, right click the app and choose Open.

    It needs your own copy of the game; no game files are included.
    The first Play builds the game on your Mac and needs the Xcode command line tools:
      xcode-select --install
  EOS
end
