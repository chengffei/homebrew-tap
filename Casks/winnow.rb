cask "winnow" do
  version "0.5.1"

  on_arm do
    sha256 "013c9f3da3cff991150f5df1a5c8fdd206e28cd5b01e439723ea93d248a3ec07"

    url "https://github.com/chengffei/winnow/releases/download/v#{version}/Winnow-#{version}-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "ccc923767126fef4f38b987bbbc35211c1160fe9eda59f80ef60ae746e5daaca"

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
