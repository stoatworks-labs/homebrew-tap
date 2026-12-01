cask "simplevis" do
  version "0.4.5"
  sha256 "95108a339e76b0289961156db27ca48f7bbed7e087194174d700b46178db1fd7"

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
