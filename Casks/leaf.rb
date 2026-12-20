cask "leaf" do
  version "0.5.3"

  on_arm do
    sha256 "e0fc1584ed7f3d8e77d4065ae517d481ae910129879381643ddca5ae7212a5c7"

    url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "338838f4feafbbe61498ade1acba475ed32b74b76a949d69a39ff6308b4fdd98"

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
