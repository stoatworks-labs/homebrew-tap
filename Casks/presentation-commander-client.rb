cask "presentation-commander-client" do
  version "1.3.3"

  on_arm do
    sha256 "da673c4b8e55bc0568a556792ed9c24c1069e46742d0a6f4468114052e2c2cf5"

    url "https://github.com/stoatworks-labs/presentation-commander-client/releases/download/v#{version}/presentation-commander-client-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "6cd8bbd22f7daeb5ecac11864d2af5f2af85c5dc0e3c53ad58a6744054e1e3ec"

    url "https://github.com/stoatworks-labs/presentation-commander-client/releases/download/v#{version}/presentation-commander-client-#{version}-x64.dmg"
  end

  name "Presentation Commander — Client"
  desc "Presenter for the stage laptop"
  homepage "https://stoatworks-labs.com/software/presentation-commander-client/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Presentation Commander Client.app"

  zap trash: [
    "~/Library/Application Support/com.presentationcommander.client",
    "~/Library/Application Support/Presentation Commander Client",
    "~/Library/Preferences/com.presentationcommander.client.plist",
    "~/Library/Saved Application State/com.presentationcommander.client.savedState",
  ]
end
