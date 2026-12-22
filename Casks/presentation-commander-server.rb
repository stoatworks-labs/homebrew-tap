cask "presentation-commander-server" do
  version "1.1.7"

  on_arm do
    sha256 "deef4479ee2b96d80fe475af529192401f856a00472e7b26982cf6f409bda0ec"

    url "https://github.com/stoatworks-labs/presentation-commander-server/releases/download/v#{version}/presentation-commander-server-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "5d87412c1ac5f87850dd0f23439df32bd8a32e68fe623631d58ff9555bdfacb2"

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
