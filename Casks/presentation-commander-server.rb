cask "presentation-commander-server" do
  version "1.1.8"

  on_arm do
    sha256 "4f6c21fa893a9dc3ac2453c5133e3bb03783341929d2fe989927a56b838676b3"

    url "https://github.com/stoatworks-labs/presentation-commander-server/releases/download/v#{version}/presentation-commander-server-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "147fcec80b82715b15731bdfcafe0772ca29ba43346a98581eb3910eebcdafc8"

    url "https://github.com/stoatworks-labs/presentation-commander-server/releases/download/v#{version}/presentation-commander-server-#{version}-x64.dmg"
  end

  name "Presentation Commander — Server"
  desc "Master control for a presentation room, over NDI"
  homepage "https://stoatworks-labs.com/software/presentation-commander-server/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Presentation Commander Server.app"

  zap trash: [
    "~/Library/Application Support/com.presentationcommander.server",
    "~/Library/Application Support/Presentation Commander Server",
    "~/Library/Preferences/com.presentationcommander.server.plist",
    "~/Library/Saved Application State/com.presentationcommander.server.savedState",
  ]
end
