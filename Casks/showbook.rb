cask "showbook" do
  version "0.2.1"
  sha256 "db9d13898175f1d9648a09f376a19b4cff393fe858352ad4aaead3a941596e71"

  url "https://github.com/stoatworks-labs/showbook/releases/download/v#{version}/Showbook_#{version}_universal.dmg"
  name "Showbook"
  desc "Every show file for your switchers, with its history"
  homepage "https://stoatworks-labs.com/software/showbook/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Showbook.app"
end
