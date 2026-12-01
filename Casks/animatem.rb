cask "animatem" do
  version "0.2.4"

  on_arm do
    sha256 "9d0a6b6ab80cf57d91a6fad1edd7699d7381da323c318ebc248bc267f294a4e6"

    url "https://github.com/stoatworks-labs/animATEM/releases/download/v#{version}/animATEM-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "e1f144fe0e56abd994d3fe32b28dc1290abbe3a9e5b524f9daa40c87ff8d9c5b"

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
