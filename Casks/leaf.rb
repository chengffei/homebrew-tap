cask "leaf" do
  version "0.5.1"
  sha256 "fc476468a4c3b23bba2bda34be047807b0b659fae2d460ab6fb051d01e0b1b95"

  url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf.dmg"
  name "Leaf"
  desc "Small, native ebook reader for EPUB, MOBI, AZW3, PDF, FB2 and CBZ"
  homepage "https://chengffei.github.io/leaf/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Leaf.app"

  zap trash: [
    "~/Library/Application Support/Leaf",
    "~/Library/Containers/com.chengffei.leaf",
    "~/Library/Preferences/com.chengffei.leaf.plist",
  ]
end
