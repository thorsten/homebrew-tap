cask "maintenance-watcher" do
  version "0.8.2"
  sha256 "886e60da750649e0df7057cf89c09f1df376d9443373de0190d8f3beee4dca0a"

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
