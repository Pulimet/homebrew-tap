cask "adbugger" do
  version "1.2.1"

  on_arm do
    sha256 "bd325adc7bb21a1cea31a904f620b95b41c62095ed7f97c6a2a7db3a8a84eadd"
    url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "ea19e716c5268edbae793bc1a016bbb75db96c5dd3304b43aa6b2c480dc32405"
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
