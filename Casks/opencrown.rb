cask "opencrown" do
  version "1.4-mac.6"
  sha256 "e5971fe3256632217ac6b82a05e3df8b4d961d872c74362b03e7e7634f2b5af3"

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
