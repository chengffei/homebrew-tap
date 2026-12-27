cask "clip" do
  version "0.14.1"
  sha256 "f799c2f881d9f488d48abec9b116b8eee9eab6e6557c1b5a33711da78509a881"

  url "https://github.com/chengffei/clip/releases/download/v#{version}/Clip-#{version}.dmg"
  name "Clip"
  desc "Menu bar screenshot, recording and OCR tool with a built-in MCP server"
  homepage "https://chengffei.github.io/clip/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Clip.app"

  uninstall quit: "com.chengffei.clip"

  zap trash: [
    "~/Library/Application Support/Clip",
    "~/Library/Caches/Clip",
    "~/Library/Caches/com.chengffei.clip",
    "~/Library/Logs/Clip",
    "~/Library/Preferences/com.chengffei.clip.plist",
  ]
end
