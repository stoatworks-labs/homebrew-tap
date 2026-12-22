cask "showmode" do
  version "0.6.1"
  sha256 "e2fc2efb94ba10f0879bbe9a0b0ddd47f07b858d0afcf44b7e9c64f33b5e609d"

  url "https://github.com/stoatworks-labs/showmode/releases/download/v#{version}/showmode-#{version}-macos-universal.dmg"
  name "Show Mode"
  desc "Stops your show Mac embarrassing you mid-show"
  homepage "https://stoatworks-labs.com/software/showmode/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Show Mode.app"
end
