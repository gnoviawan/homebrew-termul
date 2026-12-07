cask "troupe" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "d27494c2ecb3f97fbbbb6d7abc9b480c401d79ba66b034f579985f237c677331",
         intel: "ff861f88cf1a1e80d2e85562b31c1ff70ff162ec51c304abdebc4bc58843bd02"

  url "https://github.com/gnoviawan/troupe/releases/download/v#{version}/Troupe_#{version}_#{arch}.dmg"
  name "Troupe"
  desc "Terminal-native workspace and CLI agent manager"
  homepage "https://github.com/gnoviawan/troupe"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Troupe.app"

  zap trash: [
    "~/Library/Application Support/com.termul-manager.app",
    "~/Library/Caches/com.termul-manager.app",
    "~/Library/HTTPStorages/com.termul-manager.app",
    "~/Library/Logs/com.termul-manager.app",
    "~/Library/Preferences/com.termul-manager.app.plist",
    "~/Library/Saved Application State/com.termul-manager.app.savedState",
    "~/Library/WebKit/com.termul-manager.app",
  ]
end
