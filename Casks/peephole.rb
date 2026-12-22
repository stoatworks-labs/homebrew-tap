cask "peephole" do
  version "0.2.1"
  sha256 "93b2bebf49bb63ac62cd77da7e4e3467e168a760497edd4575008a2d54cf76d9"

  url "https://github.com/stoatworks-labs/peephole/releases/download/v#{version}/peephole-#{version}-macos-universal.dmg"
  name "Peephole"
  desc "Camera or capture card, full screen"
  homepage "https://stoatworks-labs.com/software/peephole/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Peephole.app"
end
