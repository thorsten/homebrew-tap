cask "sandbox-watcher" do
  version "0.13.0"
  sha256 "c63ea90261233f4a418ff064160ea9e48c6c94803bc9c7d485e6fafc445fff62"

  url "https://github.com/thorsten/sandbox-watcher/releases/download/v#{version}/Sandbox.Watcher_#{version}_aarch64.dmg"
  name "Sandbox Watcher"
  desc "Overview of your running MaibornWolff Sandbox containers"
  homepage "https://thorsten.github.io/sandbox-watcher/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself; Homebrew leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Sandbox Watcher.app"

  zap trash: [
    "~/Library/Application Support/info.rinne.sandbox-watcher",
    "~/Library/Caches/info.rinne.sandbox-watcher",
    "~/Library/LaunchAgents/Sandbox Watcher.plist",
    "~/Library/Preferences/info.rinne.sandbox-watcher.plist",
    "~/Library/Saved Application State/info.rinne.sandbox-watcher.savedState",
    "~/Library/WebKit/info.rinne.sandbox-watcher",
  ]
end
