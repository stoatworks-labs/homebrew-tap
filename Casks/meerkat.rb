cask "meerkat" do
  version "0.2.1"
  sha256 "157bc1b8c05c79c4717ce599c57686502367a275cc2e97e6ea27eaf9c48594be"

  url "https://github.com/stoatworks-labs/meerkat/releases/download/v#{version}/Meerkat_#{version}_universal.dmg"
  name "Meerkat"
  desc "Find every PTZ camera on the network and set its address"
  homepage "https://stoatworks-labs.com/software/meerkat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Meerkat.app"
end
