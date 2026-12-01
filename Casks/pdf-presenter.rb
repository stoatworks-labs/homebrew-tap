cask "pdf-presenter" do
  version "1.7.4"
  sha256 "424349f93b5c124b99574778eb459ee94ee55bb74a02112dfff20b9583a117ef"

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
