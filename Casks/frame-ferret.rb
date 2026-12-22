cask "frame-ferret" do
  version "0.5.2"
  sha256 "83a3288fa1fe678b17c1d5a08e6b01d5c430e1fd966275f650bb08b8f61cb079"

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
