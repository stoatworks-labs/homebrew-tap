cask "atem-fleet-admin" do
  version "0.4.11"
  sha256 "119be9d7a0d08a3e7d0fa108d04362fcf4dccb369ecd8e4d5c7e321ca16fa571"

  url "https://github.com/stoatworks-labs/atem-fleet-admin/releases/download/v#{version}/atem-fleet-admin-#{version}-macos-universal.dmg"
  name "ATEM Fleet Admin"
  desc "Set up every ATEM in the fleet at once"
  homepage "https://stoatworks-labs.com/software/atem-fleet-admin/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ATEM Fleet Admin.app"

  zap trash: [
    "~/Library/Application Support/ATEM Fleet Admin",
    "~/Library/Application Support/com.allansargeant.atem-fleet-admin",
    "~/Library/Preferences/com.allansargeant.atem-fleet-admin.plist",
    "~/Library/Saved Application State/com.allansargeant.atem-fleet-admin.savedState",
  ]
end
