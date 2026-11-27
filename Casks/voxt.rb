cask "voxt" do
  version "2.1.3"
  sha256 "df760280097fbe1b4a61d4366f49cff296d91089fa572230de9806a153aa4ec6"

  url "https://github.com/sgl-project/sglang-omni/releases/download/voxt-v#{version}/Voxt-#{version}-arm64.dmg"
  name "Voxt"
  desc "Voice input, translation and rewriting with local speech models"
  homepage "https://github.com/sgl-project/sglang-omni/tree/main/Voxt"

  livecheck do
    url :url
    regex(/^voxt-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Voxt.app"

  zap trash: [
    "~/Library/Application Support/VoxtNew",
    "~/Library/Caches/VoxtNew",
    "~/Library/HTTPStorages/dev.hehehai.voxtnew",
    "~/Library/Logs/VoxtNew",
    "~/Library/Preferences/dev.hehehai.voxtnew.plist",
    "~/Library/WebKit/dev.hehehai.voxtnew",
  ]
end
