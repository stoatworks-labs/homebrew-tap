cask "frame-ferret" do
  version "0.4.0"
  sha256 "75003032b1337fa6e1b916d5582e6ca2fa4a9c45ac587830316019f22901396d"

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
