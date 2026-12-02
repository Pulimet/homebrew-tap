cask "adbugger" do
  version "1.0.11"
  sha256 "156d69a3e042312de035a21abe2bdfe7b56463eb75867b15b7ed25c1344f1a6b"

  url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}.dmg"
  name "ADBugger"
  desc "Debugging tool for Android developers using real devices and emulators"
  homepage "https://pulimet.github.io/ADBugger/"

  depends_on cask: "android-platform-tools"

  app "ADBugger.app"

  zap trash: [
    "~/Library/Preferences/net.alexandroid.adbugger.plist",
    "~/Library/Application Support/ADBugger",
  ]
end
