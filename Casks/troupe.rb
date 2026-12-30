cask "troupe" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "64a0c218dae3e6fe25f5e71887fcf290913fc0a4c11faee9f8ac501ed4a02dc7",
         intel: "2295f6da9a2d670b7684356a597f609a9faed332d93ec1cd6d518b8cb602ef88"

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
