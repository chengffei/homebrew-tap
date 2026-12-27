cask "uptick" do
  version "0.10.1"
  sha256 "f9b9a76ced9c69c7222360b6ef4bed943bfa95fb4984a08f8d267d4b47dce7c2"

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
