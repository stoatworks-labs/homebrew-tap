cask "leqtion" do
  version "0.1.5"

  on_arm do
    sha256 "bd680c7ed734275f0e88a285b2b5855ea6d4d3884951beb96f21019a2697624c"

    url "https://github.com/stoatworks-labs/LEQtion/releases/download/v#{version}/leqtion-#{version}-macos-aarch64.dmg"
  end
  on_intel do
    sha256 "fe8f551d6d241c58e0ffd3ca2ec243c3586660c92b7463b0e91ef89562fa4b00"

    url "https://github.com/stoatworks-labs/LEQtion/releases/download/v#{version}/leqtion-#{version}-macos-x86_64.dmg"
  end

  name "LEQtion"
  desc "Sound level meter and dual-channel analyser"
  homepage "https://stoatworks-labs.com/software/leqtion/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "LEQtion.app"

  zap trash: [
    "~/Library/Application Support/com.allansargeant.leqtion",
    "~/Library/Application Support/LEQtion",
    "~/Library/Preferences/com.allansargeant.leqtion.plist",
    "~/Library/Saved Application State/com.allansargeant.leqtion.savedState",
  ]
end
