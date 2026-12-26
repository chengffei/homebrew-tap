cask "clip" do
  version "0.14.0"
  sha256 "2c402ff1d215e54b6fd2e0395cf0e69d55b614519d0dc597c3abf3fb6224e4d6"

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
