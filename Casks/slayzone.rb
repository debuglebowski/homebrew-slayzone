cask "slayzone" do
  version "0.45.0"

  on_arm do
    sha256 "a5c400c8851ddd8897070424dfaec20b7da3c8de91cfac62a52df67c834370ff"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.45.0/SlayZone-arm64.dmg"
  end

  on_intel do
    sha256 "8f11945bfa6aef79ecce741d5d4de2f585e65c803775374d176676114c267d1b"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.45.0/SlayZone-x64.dmg"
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