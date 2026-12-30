cask "leaf" do
  version "0.5.6"

  on_arm do
    sha256 "94d2d6451a57438743a87bac8b2cce9bdb13e6fa3056c6b070ba06cd6e68453b"

    url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "8152180186c3e6374136fa2775f19c35298556913e57bb2b7281bd3de67b706e"

    url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf.dmg"
  end

  name "Leaf"
  desc "Small, native ebook reader for EPUB, MOBI, AZW3, PDF, FB2, CBZ and TXT"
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
