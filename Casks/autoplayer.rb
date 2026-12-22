cask "autoplayer" do
  version "0.2.2"
  sha256 "1ed9d28941c7468ea48fb74895a926d7646d2fdd5c8925a09d728e5183034ec3"

  url "https://github.com/stoatworks-labs/autoplayer/releases/download/v#{version}/autoplayer-#{version}-macos-universal.dmg"
  name "autoplayer"
  desc "Mitti on switchers it's never heard of (preview)"
  homepage "https://stoatworks-labs.com/software/autoplayer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "autoplayer.app"

  zap trash: [
    "~/Library/Application Support/autoplayer",
    "~/Library/Application Support/com.allansargeant.automitti",
    "~/Library/Application Support/com.allansargeant.autoplayer",
    "~/Library/Preferences/com.allansargeant.automitti.plist",
    "~/Library/Preferences/com.allansargeant.autoplayer.plist",
    "~/Library/Saved Application State/com.allansargeant.automitti.savedState",
    "~/Library/Saved Application State/com.allansargeant.autoplayer.savedState",
  ]
end
