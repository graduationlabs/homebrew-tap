cask "yappa@beta" do
  version "1.0.0-beta.1"
  sha256 "61dffce0fa81c1a5a3dcec72db649f62b144f10caa8fb9d29395dd953dfa0cf8"

  url "https://github.com/graduationlabs/yappa-mac/releases/download/v#{version}/Yappa-v#{version}-arm64.zip"
  name "Yappa (Beta)"
  desc "Local-first dictation"
  homepage "https://github.com/graduationlabs/yappa-mac"

  conflicts_with cask: "yappa"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Yappa.app"
  binary "#{appdir}/Yappa.app/Contents/MacOS/yappa"

  uninstall script: {
    executable: "#{appdir}/Yappa.app/Contents/MacOS/yappa",
    args:       ["disable"],
  }
end
