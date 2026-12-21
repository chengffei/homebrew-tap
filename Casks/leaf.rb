cask "leaf" do
  version "0.5.4"

  on_arm do
    sha256 "a77adcadf8f7c937a36d6c14ef63b1b123483294ad74602f721dbbfc4b97978d"

    url "https://github.com/chengffei/leaf/releases/download/v#{version}/Leaf-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "b4975c7f4061baa1b0ea242943f12bd30b8d8c7f066761261c84d300dd53c64f"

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
