cask "clip" do
  version "0.13.1"
  sha256 "d06bbb14c97c5c3f28906f733bf1c53b4890db7b65161b641e50885940525671"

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
