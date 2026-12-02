cask "adbugger" do
  version "1.0.12"
  sha256 "f9d0136bdbdf59571d26f980e1c5440445baa69b5c4c90d094423ec3d81d77e0"

  url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}.dmg"
  name "ADBugger"
  desc "Debugging tool for Android developers using real devices and emulators"
  homepage "https://pulimet.github.io/ADBugger/"

  depends_on cask: "android-platform-tools"

  app "ADBugger.app"

  # The app is not notarized yet, so clear the quarantine flag to let it launch
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ADBugger.app"]
  end

  zap trash: [
    "~/Library/Preferences/net.alexandroid.adbugger.plist",
    "~/Library/Application Support/ADBugger",
  ]
end
