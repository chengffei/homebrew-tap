cask "rill" do
  version "0.10.1"
  sha256 "c49ab0386ad40839b92c536e15d3260c8c75ff7672a3eb31d9df23c0642f8c02"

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
