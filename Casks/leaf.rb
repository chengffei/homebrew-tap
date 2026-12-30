cask "leaf" do
  version "0.5.7"

  on_arm do
    sha256 "f35505e80bf797e0e177fb521f4f82d62c60e73bbf9b46ff4e90ab225f8ca4a9"

    url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "aec54a232319c47bd7561163f1268e0ec20445b19ea11e500ec88a85e61f87f5"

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
