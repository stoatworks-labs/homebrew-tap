cask "simplevis" do
  version "0.4.6"
  sha256 "8577ab570dc2e4d8b7158a91eac2b1ae4756530257f9b59bddb01fdf63dfc32a"

  url "https://github.com/stoatworks-labs/simpleVIS/releases/download/v#{version}/simpleVIS_#{version}_universal.dmg"
  name "simpleVIS"
  desc "See your lighting programming, before the room"
  homepage "https://stoatworks-labs.com/software/simplevis/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "simpleVIS.app"

  zap trash: [
    "~/Library/Application Support/com.allansargeant.simplevis",
    "~/Library/Application Support/simpleVIS",
    "~/Library/Preferences/com.allansargeant.simplevis.plist",
    "~/Library/Saved Application State/com.allansargeant.simplevis.savedState",
  ]
end
