cask "textmate" do
  version "2.6.3"
  sha256 "0af99057dfef444e887aaef532f87bcbed3b20244a372ae6917add7778f5e88c"

  url "https://github.com/textmatelives/textmate/releases/download/v#{version}/TextMate-#{version}.tbz"
  name "TextMate"
  desc "General-purpose text editor"
  homepage "https://github.com/textmatelives/textmate"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "textmate@beta"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TextMate.app"
  binary "#{appdir}/TextMate.app/Contents/MacOS/mate"

  uninstall quit: "com.macromates.TextMate"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.macromates.textmate.sfl*",
    "~/Library/Application Support/TextMate",
    "~/Library/Caches/com.apple.helpd/Generated/TextMate #{version.major} Help*",
    "~/Library/Caches/com.macromates.TextMate",
    "~/Library/Preferences/com.macromates.TextMate.plist",
    "~/Library/Preferences/com.macromates.TextMate.preview.plist",
    "~/Library/Saved Application State/com.macromates.TextMate.savedState",
  ]
end
