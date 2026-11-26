cask "troupe" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "2791faca0d979a4e1631d30530aaf69cdfeafa5b32ae53fa5d161ce6cb1e77b2",
         intel: "9afdaf740f8afdb8493831d9233adde232dd00c4a39afd236b04af5d6e04a327"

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
