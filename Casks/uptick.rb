cask "uptick" do
  version "0.7.0"
  sha256 "79e7c739d283fe9820f655bb2300b88700af817944e1e5d24347445e8afe7d20"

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
