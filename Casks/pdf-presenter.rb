cask "pdf-presenter" do
  version "1.9.1"
  sha256 "ae290729d5ff8e8b72cf3872db49e1a8b4c6342be6c40ea3610225c4e8a896ab"

  url "https://github.com/stoatworks-labs/pdf-presenter/releases/download/v#{version}/pdf-presenter-#{version}-universal.dmg"
  name "PDF Presenter"
  desc "PDF presenter, and not much else"
  homepage "https://stoatworks-labs.com/software/pdf-presenter/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "PDF Presenter.app"

  zap trash: [
    "~/Library/Application Support/com.allansargeant.pdf-presenter",
    "~/Library/Application Support/PDF Presenter",
    "~/Library/Preferences/com.allansargeant.pdf-presenter.plist",
    "~/Library/Saved Application State/com.allansargeant.pdf-presenter.savedState",
  ]
end
