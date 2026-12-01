cask "atem-scopes" do
  version "0.2.5"

  on_arm do
    sha256 "60fd490ab4b6a6d070d173107131c452b38be177c6c9107c85884c14c8280539"

    url "https://github.com/stoatworks-labs/atem-scopes/releases/download/v#{version}/atem-scopes-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "bf2cf9cd347d255810f152e815faca4b76a7ea78a441c71381921e52a508d09e"

    url "https://github.com/stoatworks-labs/atem-scopes/releases/download/v#{version}/atem-scopes-#{version}.dmg"
  end

  name "atem-scopes"
  desc "Scopes around an ATEM multiview"
  homepage "https://stoatworks-labs.com/software/atem-scopes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "atem-scopes.app"

  zap trash: [
    "~/Library/Application Support/atem-scopes",
    "~/Library/Application Support/com.stoatworks.atem-scopes",
    "~/Library/Preferences/com.stoatworks.atem-scopes.plist",
    "~/Library/Saved Application State/com.stoatworks.atem-scopes.savedState",
  ]
end
