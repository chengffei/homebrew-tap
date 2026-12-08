cask "leaf" do
  version "0.5.2"
  sha256 "c3280e5c2ccc7fb16c307692a15a5e6b5ec694677c6f84b72e71acc68248adfd"

  url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf.dmg"
  name "Leaf"
  desc "Small, native ebook reader for EPUB, MOBI, AZW3, PDF, FB2 and CBZ"
  homepage "https://chengffei.github.io/leaf/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Leaf.app"

  zap trash: [
    "~/Library/Application Support/Leaf",
    "~/Library/Containers/com.chengffei.leaf",
    "~/Library/Preferences/com.chengffei.leaf.plist",
  ]
end
