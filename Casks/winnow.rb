cask "winnow" do
  version "0.5.2"

  on_arm do
    sha256 "4ce6946d3b65f0ea7f6724b2d7710dccd799a702f336ab520897c8f1e0c7ff2d"

    url "https://github.com/chengffei/winnow/releases/download/v#{version}/Winnow-#{version}-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "3f1bcc73c23e2e4c9bb9a1b6b67830e839d243ac8a55e9806e7085c1b8556165"

    url "https://github.com/chengffei/winnow/releases/download/v#{version}/Winnow-#{version}.dmg"
  end

  name "Winnow"
  desc "Duplicate file and folder cleanup, also on network drives"
  homepage "https://chengffei.github.io/winnow/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Winnow.app"

  uninstall quit: "com.chengffei.winnow"

  zap trash: [
    "~/Library/Application Support/Winnow",
    "~/Library/Preferences/com.chengffei.winnow.plist",
  ]
end
