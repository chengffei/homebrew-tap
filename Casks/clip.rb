cask "clip" do
  version "0.14.2"
  sha256 "b90a0dab607238dcb7e0954130a8a374416ee516cfd39cd3f4d9d060725c5a28"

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
