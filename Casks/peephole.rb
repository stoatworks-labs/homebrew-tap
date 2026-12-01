cask "peephole" do
  version "0.2.0"
  sha256 "6bc2e5dddf842cd59f8deab05aebce87662f87c5d0e277984f9262efe66e8bc3"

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
