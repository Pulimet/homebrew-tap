cask "adbugger" do
  version "1.2.2"

  on_arm do
    sha256 "9d22f60cbc47d5acac215d1707eee0832afc071910549c73666f625fb554c954"
    url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "89a6c2833f7f22d7ca2b0174c25789270c4a5f1c3c676d02355454cfb1fd0915"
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
