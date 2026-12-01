cask "leqtion" do
  version "0.1.4"

  on_arm do
    sha256 "de29de1b42f6c04bff78d2b9eb83688f88f088ac299cd6018d2a1ec2cec8721c"

    url "https://github.com/stoatworks-labs/LEQtion/releases/download/v#{version}/leqtion-#{version}-macos-aarch64.dmg"
  end
  on_intel do
    sha256 "07f13b97f1a1fe48838108ff052054ea8cf7cae4e4b59ebbbccc489898a564a7"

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
