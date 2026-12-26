cask "leaf" do
  version "0.5.5"

  on_arm do
    sha256 "e9d834d54d789e1ef38d0ef3ac241b10e494c1d76ac1de5730db43b6f88c062c"

    url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "2b1e4b93f129acd02bc17fa78b78b518817fc2c7ee30adaec4550a2bb38c7933"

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
