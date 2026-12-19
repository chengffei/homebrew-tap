cask "leaf" do
  version "0.5.3"
  sha256 "f9ed97b2984d6307d27f95a77a2becaa2280ad91e1272dc39685d006130d7863"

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
