cask "troupe" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "03018676d24d3ec4bb3c08d1da7c5bd3819701c834654702c69d71692e7981ae",
         intel: "d9285a41b9895aa6ebf24f4ad4d976898901c3a18b018985d2c4b8c6f96d7d3a"

  url "https://github.com/gnoviawan/troupe/releases/download/v#{version}/Troupe_#{version}_#{arch}.dmg"
  name "Troupe"
  desc "Terminal-native workspace and CLI agent manager"
  homepage "https://github.com/gnoviawan/troupe"

  auto_updates true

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
