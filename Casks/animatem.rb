cask "animatem" do
  version "0.2.5"

  on_arm do
    sha256 "7cc39b12c1895358a68e08443e91c1d8760ad262d2be5e592e79f330c363cc0b"

    url "https://github.com/stoatworks-labs/animATEM/releases/download/v#{version}/animATEM-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "dccdb7c3d9578067d45939b9ba877a2e177dd838d85a5119449ccdae27ac9b06"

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
