cask "simplecue" do
  version "0.5.4"
  sha256 "b5993abddb7963c5aec673b6593e7f30eb75e633229530b2f6b0147ca8eb8248"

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
