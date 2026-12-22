cask "presentation-commander-client" do
  version "1.3.6"

  on_arm do
    sha256 "76c666ddcbbd1c05e0a45bbbf3788dd7cb3feed666a83e53c88a3965a0c52ec7"

    url "https://github.com/stoatworks-labs/presentation-commander-client/releases/download/v#{version}/presentation-commander-client-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "c85fac0f99955a6bcd44add755be3634d3eb5715be07ffa10002cdd982b5b06c"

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
