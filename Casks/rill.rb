cask "rill" do
  version "0.9.0"
  sha256 "2a0cb81410d4c7d9eb35839768360ceb87cb8504a16045adf98fe4fe954658c8"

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
