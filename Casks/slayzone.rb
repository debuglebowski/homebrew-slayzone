cask "slayzone" do
  version "0.44.0"

  on_arm do
    sha256 "496a206063fb3117b31af72ab63ec4cb25ed629c574f024323d57ade0f81a635"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.44.0/SlayZone-arm64.dmg"
  end

  on_intel do
    sha256 "cf20799f79eb54d1c1732aa780dc3954b6066ac8fa9dc7e3d657b4be479e9ac1"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.44.0/SlayZone-x64.dmg"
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