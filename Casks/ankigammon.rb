cask "ankigammon" do
  version "1.20.1"
  sha256 "663f7a9a3afacdcbf5a5076a98ebc697a6ddab639b1e497237570d8dfc8cb103"

  url "https://github.com/Deinonychus999/AnkiGammon/releases/download/v#{version}/AnkiGammon-macOS.dmg"
  name "AnkiGammon"
  desc "Turn backgammon mistakes into Anki flashcards"
  homepage "https://ankigammon.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AnkiGammon.app"

  zap trash: [
    "~/Library/Caches/AnkiGammon",
    "~/Library/Preferences/com.ankigammon.app.plist",
  ]
end
