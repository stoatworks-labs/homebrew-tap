cask "simplecue" do
  version "0.5.3"
  sha256 "7ef71d0742950c12a8490fb79bd735a330f4db61489a31b85e78691ea7948047"

  url "https://github.com/stoatworks-labs/simplecue/releases/download/v#{version}/simplecue-#{version}-macos-universal.dmg"
  name "SimpleCue"
  desc "Audio cue player for theatre"
  homepage "https://stoatworks-labs.com/software/simplecue/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SimpleCue.app"

  zap trash: [
    "~/Library/Application Support/com.allansargeant.simplecue",
    "~/Library/Application Support/SimpleCue",
    "~/Library/Preferences/com.allansargeant.simplecue.plist",
    "~/Library/Saved Application State/com.allansargeant.simplecue.savedState",
  ]
end
