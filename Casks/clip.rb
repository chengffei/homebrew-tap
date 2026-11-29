cask "clip" do
  version "0.12.0"
  sha256 "bcb19ce902e9c34fc672d7b08d7614f9b536dc4aa8c067232c04477dd3dffc4e"

  url "https://github.com/chengffei/clip/releases/download/v#{version}/Clip-#{version}.dmg"
  name "Clip"
  desc "Menu bar screenshot, recording and OCR tool with a built-in MCP server"
  homepage "https://chengffei.github.io/clip/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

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
