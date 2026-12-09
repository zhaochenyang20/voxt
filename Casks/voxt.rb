cask "voxt" do
  version "2.2.0"
  sha256 "2d96d5ebbc73587312b2078b3d6d575c77723b8971c143b8151c7bfce31c2fdf"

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
