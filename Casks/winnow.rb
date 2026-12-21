cask "winnow" do
  version "0.5.0"

  on_arm do
    sha256 "a9ac727d3470f9ebcf5a46eaefc9d3a8913bb2f10f61e6766ef55ed307de2b0e"

    url "https://github.com/chengffei/winnow/releases/download/v#{version}/Winnow-#{version}-AppleSilicon.dmg"
  end
  on_intel do
    sha256 "570a64146c524186cea15a5133014f63fff460497ce0fbeaea5dcc390925a3d5"

    url "https://github.com/chengffei/winnow/releases/download/v#{version}/Winnow-#{version}.dmg"
  end

  name "Winnow"
  desc "Duplicate file and folder cleanup, also on network drives"
  homepage "https://chengffei.github.io/winnow/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Winnow.app"

  uninstall quit: "com.chengffei.winnow"

  zap trash: [
    "~/Library/Application Support/Winnow",
    "~/Library/Preferences/com.chengffei.winnow.plist",
  ]
end
