cask "frame-ferret" do
  version "0.5.1"
  sha256 "e0b4fbfa3255e256ed6e95b5515d49f9956e6e6e5d9a939db994ce89764c8612"

  url "https://github.com/stoatworks-labs/frame-ferret/releases/download/v#{version}/frame-ferret-#{version}-macos-universal.dmg"
  name "Frame Ferret"
  desc "Software virtual capture card"
  homepage "https://stoatworks-labs.com/software/frame-ferret/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Frame Ferret.app"

  zap trash: [
    "~/Library/Application Support/com.allansargeant.frame-ferret",
    "~/Library/Application Support/Frame Ferret",
    "~/Library/Preferences/com.allansargeant.frame-ferret.plist",
    "~/Library/Saved Application State/com.allansargeant.frame-ferret.savedState",
  ]
end
