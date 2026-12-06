cask "adbugger" do
  version "1.2.3"

  on_arm do
    sha256 "494388d48b485b3e86ec6f4191c8e22899e5eda1a8f9afae9b3f2d546cd041fc"
    url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "b1e6b954edc523b1a55476c974cd1bbb3ffcad5bf31bafbcdbc22983568ce659"
    url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}-x64.dmg"
  end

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
