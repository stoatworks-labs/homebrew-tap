cask "remora" do
  version "0.7.0"
  sha256 "886985ea8ca80abeacebe48ace55ac912bcc49c4c6a2a9ef1e937be9ed4f82f6"

  url "https://github.com/stoatworks-labs/remora/releases/download/v#{version}/remora-#{version}-macos-universal.dmg"
  name "Remora"
  desc "Waves SuperRack follows the desk's selected channel"
  homepage "https://stoatworks-labs.com/software/remora/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Remora.app"
end
