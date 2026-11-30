cask "maintenance-watcher" do
  version "0.5.1"
  sha256 "a4e6827192bb687b2aa179ddddec068777db74bd2da9793fdcba81f433b3db67"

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
