cask "yappa@beta" do
  version "1.0.1-beta.1"
  sha256 "332b7aa0d556f3644cb6cc5683c791dcc9a8ac28183bb162938940c0bafd5ae1"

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
