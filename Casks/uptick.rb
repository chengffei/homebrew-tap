cask "uptick" do
  version "0.8.0"
  sha256 "f0a920c1c8c32a15258b2b97fabab9571758a12abfc9e4e6606a9705800e7ab0"

  url "https://github.com/chengffei/uptick/releases/download/v#{version}/Uptick-#{version}.dmg"
  name "Uptick"
  desc "Open-source app updater that verifies each download before installing"
  homepage "https://chengffei.github.io/uptick/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Uptick.app"

  uninstall quit: "com.chengffei.uptick"

  zap trash: [
    "~/Library/Application Support/Uptick",
    "~/Library/Caches/com.chengffei.uptick",
    "~/Library/Caches/Uptick",
    "~/Library/HTTPStorages/com.chengffei.uptick",
    "~/Library/Preferences/com.chengffei.uptick.plist",
  ]
end
