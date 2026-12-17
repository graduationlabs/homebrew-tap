cask "yappa" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/graduationlabs/yappa-mac/releases/download/v#{version}/Yappa-v#{version}-arm64.zip"
  name "Yappa"
  desc "Local-first dictation"
  homepage "https://github.com/graduationlabs/yappa-mac"

  conflicts_with cask: "yappa@beta"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Yappa.app"
  binary "#{appdir}/Yappa.app/Contents/MacOS/yappa"

  uninstall script: {
    executable: "#{appdir}/Yappa.app/Contents/MacOS/yappa",
    args:       ["disable"],
  }
end
