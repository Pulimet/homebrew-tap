cask "adbugger" do
  version "1.0.13"
  sha256 "d603f28ef322ee72016eb309150c5472c8513268c9fff5eb3f141af34f1c6d24"

  url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}.dmg"
  name "ADBugger"
  desc "Debugging tool for Android developers using real devices and emulators"
  homepage "https://pulimet.github.io/ADBugger/"

  depends_on cask: "android-platform-tools"

  app "ADBugger.app"

  # The app is not notarized yet, so clear the quarantine flag to let it launch
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ADBugger.app"]
  end

  zap trash: [
    "~/Library/Preferences/net.alexandroid.adbugger.plist",
    "~/Library/Application Support/ADBugger",
  ]
end
