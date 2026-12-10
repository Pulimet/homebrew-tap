cask "adbugger" do
  version "1.3.0"

  on_arm do
    sha256 "2c156f60e3b228847764b15762ae29be922fcd7de4cc53c9e6d7984bb3d841a9"
    url "https://github.com/Pulimet/ADBugger/releases/download/v#{version}/ADBugger-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "ebf3bcf120ba10e344fa59eb3efa62af0285344c55a24746cbe301fe8d38d560"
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
