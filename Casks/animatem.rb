cask "animatem" do
  version "0.2.6"

  on_arm do
    sha256 "eb6997c1578f8a24069f40df7490b503ee983d71cf58c3bf5b3f02e160dd8ce6"

    url "https://github.com/stoatworks-labs/animATEM/releases/download/v#{version}/animATEM-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "cbef686783d4fa0f31571dc977d6433391dc57e1c7aa6a57204d1eb4c92b3c69"

    url "https://github.com/stoatworks-labs/animATEM/releases/download/v#{version}/animATEM-#{version}.dmg"
  end

  name "animATEM"
  desc "ATEM control with DVE preview"
  homepage "https://stoatworks-labs.com/software/animatem/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "animATEM.app"

  zap trash: [
    "~/Library/Application Support/animATEM",
    "~/Library/Application Support/com.allansargeant.animatem",
    "~/Library/Preferences/com.allansargeant.animatem.plist",
    "~/Library/Saved Application State/com.allansargeant.animatem.savedState",
  ]
end
