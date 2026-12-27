cask "sandbox-watcher" do
  version "0.13.1"
  sha256 "57c5a8fa631c7e9c665ef86e6e3788c476419e2b1e89c4ee830af1a752621535"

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
