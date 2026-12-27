cask "uptick" do
  version "0.10.0"
  sha256 "50767721ec892bd8ed99afc25ff1b8498a8f133bf1ebf59a090461d4868bf661"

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
