cask "lanework" do
  version "0.33.0"
  sha256 "0e010e1af2b93e3d4dad4181d25cf2a81f6cb262e9311d6b99ce5e63ef037d50"

  url "https://github.com/lanework-dev/lanework/releases/download/v#{version}/Lanework-#{version}-arm64.dmg"
  name "Lanework"
  desc "Orchestrate coding agents: approve the plan, check the proof"
  homepage "https://github.com/lanework-dev/lanework"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (electron-updater, published releases only).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Lanework.app"

  # Only Lanework's own data. Never the agents' (~/.claude, ~/.codex, ...).
  zap trash: [
    "~/.lanew",
    "~/Library/Application Support/Lanework",
    "~/Library/Caches/@laneworkdesktop-updater",
    "~/Library/Caches/com.lanework.desktop",
    "~/Library/Caches/com.lanework.desktop.ShipIt",
    "~/Library/Preferences/com.lanework.desktop.plist",
    "~/Library/Saved Application State/com.lanework.desktop.savedState",
  ]
end
