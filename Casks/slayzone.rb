cask "slayzone" do
  version "0.46.0"

  on_arm do
    sha256 "8692cb745f55988ca4103cc7ed7ff301096a74ee1a07d4a63b76b93a6744f7ee"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.46.0/SlayZone-arm64.dmg"
  end

  on_intel do
    sha256 "d95efc29c224d8874f9b1abec1d39ec127ca26b9a8b0441f97be0b8c56160101"
    url "https://github.com/debuglebowski/slayzone/releases/download/v0.46.0/SlayZone-x64.dmg"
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