cask "showbook" do
  version "0.2.2"
  sha256 "e546bb4062655f30fe29c51edf97a8fac18707a1d72f9a3eeac2d5657b752167"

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
