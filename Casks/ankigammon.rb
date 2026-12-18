cask "ankigammon" do
  version "1.21.0"
  sha256 "ff874431edddff9113c2fe018a0b91816dced8bc698be941f1328cf81ede27d3"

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
