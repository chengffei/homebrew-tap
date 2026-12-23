cask "rill" do
  version "0.10.0"
  sha256 "2ec19b76b72a7352a13748d0143be77c484e5c542a1c727b2ae65d63dd89fd23"

  url "https://github.com/chengffei/rill/releases/download/v#{version}/Rill-#{version}.dmg"
  name "Rill"
  desc "Menu bar power and energy monitor for MacBook"
  homepage "https://chengffei.github.io/rill/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Rill.app"

  uninstall quit: "io.github.chengffei.rill"

  zap trash: [
    "~/Library/Application Support/Rill",
    "~/Library/Preferences/io.github.chengffei.rill.plist",
  ]
end
