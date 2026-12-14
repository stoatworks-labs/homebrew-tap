cask "wyvern" do
  version "0.4.0"
  sha256 "e3b37d815462b5114c233807b22224718a55df118fd0e10bf23190d2bb1e0e78"

  url "https://github.com/stoatworks-labs/wyvern/releases/download/v#{version}/Wyvern-#{version}-macos.dmg"
  name "Wyvern"
  desc "Event's recordings, decks and deliverables, on your own computer"
  homepage "https://stoatworks-labs.com/software/wyvern/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Wyvern.app"
end
