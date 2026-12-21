cask "nib" do
  version "0.15.0"
  sha256 "7dd56222a7109e3dd25df7eadc4a6d0c682302cc5b55198e73c6d6ac4d7c9fa1"

  url "https://github.com/chengffei/nib/releases/download/v#{version}/Nib-#{version}.dmg"
  name "Nib"
  desc "Markdown reader and editor with a terminal beside it for AI coding agents"
  homepage "https://chengffei.github.io/nib/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Nib.app"

  uninstall quit: "com.chengffei.nib"

  zap trash: [
    "~/Library/Application Support/Nib",
    "~/Library/Preferences/com.chengffei.nib.plist",
  ]
end
