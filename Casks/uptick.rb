cask "uptick" do
  version "0.9.1"
  sha256 "5010496fa1bd1284e1f65cc8e61efe4418af47740b72ddc3aff5b5103950ac54"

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
