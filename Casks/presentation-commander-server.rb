cask "presentation-commander-server" do
  version "1.1.5"

  on_arm do
    sha256 "e03da5a284704ccef356b230bbda76bd68f39d83383bee76ddc313e299ba447a"

    url "https://github.com/stoatworks-labs/presentation-commander-server/releases/download/v#{version}/presentation-commander-server-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "0fc077b6e88eb3db118c11a581906acc24291c1633abf20169be6f479235522b"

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
