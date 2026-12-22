cask "flock-manager" do
  version "0.2.10"
  sha256 "b3d464ace1324ae6d9f53aa973852093314a0f9693cd2d9bf90ea8a17af6d680"

  url "https://github.com/stoatworks-labs/flock/releases/download/v#{version}/flock-#{version}-macos-app.dmg"
  name "Flock"
  desc "Every BirdDog Play decoder from one page"
  homepage "https://stoatworks-labs.com/software/flock/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "flock.app"

  zap trash: [
    "~/Library/Application Support/com.allansargeant.flock",
    "~/Library/Application Support/com.allansargeant.flock-launcher",
    "~/Library/Application Support/flock",
    "~/Library/Preferences/com.allansargeant.flock-launcher.plist",
    "~/Library/Preferences/com.allansargeant.flock.plist",
    "~/Library/Saved Application State/com.allansargeant.flock-launcher.savedState",
    "~/Library/Saved Application State/com.allansargeant.flock.savedState",
  ]
end
