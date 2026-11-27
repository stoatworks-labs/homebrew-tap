cask "frame-ferret" do
  version "0.5.0"
  sha256 "48a44ea0dbd01d7b3fa40b5738869567b2eb403252cfd61748952f33449505fc"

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
