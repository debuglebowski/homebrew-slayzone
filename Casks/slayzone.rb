cask "slayzone" do
  version "0.43.0"

  on_arm do
    sha256 "1209eaa2760db2addf91dada39399e1a11d5add174c577014efd15c9850df832"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.43.0/SlayZone-arm64.dmg"
  end

  on_intel do
    sha256 "6af3e0d0ef1579291f499531c6a9d61b52f16c9cb010399a5b2c0c988ac5ad23"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.43.0/SlayZone-x64.dmg"
  end

  name "SlayZone"
  desc "Desktop task management with integrated AI coding assistants"
  homepage "https://github.com/debuglebowski/slayzone"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "SlayZone.app"

  zap trash: [
    "~/Library/Application Support/SlayZone",
    "~/Library/Preferences/com.slayzone.app.plist",
    "~/Library/Caches/com.slayzone.app",
    "~/Library/Logs/SlayZone",
  ]
end