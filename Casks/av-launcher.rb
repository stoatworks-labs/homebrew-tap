cask "av-launcher" do
  version "0.4.0"
  sha256 "e2bca467abcdc97486547616169fdc121fde20226af906099219e50121cc354b"

  url "https://github.com/stoatworks-labs/av-launcher/releases/download/v#{version}/av-launcher-#{version}-macos-universal.dmg"
  name "av-launcher"
  desc "One tray launcher for all my web-server apps"
  homepage "https://stoatworks-labs.com/software/av-launcher/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AV Launcher.app"

  zap trash: [
    "~/Library/Application Support/AV Launcher",
    "~/Library/Application Support/com.allansargeant.av-launcher",
    "~/Library/Preferences/com.allansargeant.av-launcher.plist",
    "~/Library/Saved Application State/com.allansargeant.av-launcher.savedState",
  ]
end
