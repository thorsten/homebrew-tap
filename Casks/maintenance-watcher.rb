cask "maintenance-watcher" do
  version "0.8.0"
  sha256 "bea2ecc06b736ed9fe007913d7784443991b544919df2590c19f4cb32db5efb3"

  url "https://github.com/thorsten/maintenance-watcher/releases/download/v#{version}/MaintenanceWatcher-#{version}.dmg"
  name "Maintenance Watcher"
  desc "Menu bar app that shows open dependency-update pull requests"
  homepage "https://thorsten.github.io/maintenance-watcher/"

  livecheck do
    url "https://thorsten.github.io/maintenance-watcher/appcast.xml"
    strategy :sparkle
  end

  # The app updates itself with Sparkle; Homebrew leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Maintenance Watcher.app"

  zap trash: [
    "~/Library/Application Support/info.rinne.maintenance-watcher",
    "~/Library/Caches/info.rinne.maintenance-watcher",
    "~/Library/Logs/info.rinne.maintenance-watcher",
    "~/Library/Preferences/info.rinne.maintenance-watcher.plist",
  ]
end
