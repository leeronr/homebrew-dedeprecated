cask "textmate@beta" do
  version "2.6.3-undead-beta.1"
  sha256 "2a35cebae6545b5f885f987e8ab3d45e73d477682bc685fc73cc188ec0a0c5d0"

  url "https://github.com/textmatelives/textmate/releases/download/v#{version}/TextMate-#{version}.tbz"
  name "TextMate"
  desc "General-purpose text editor"
  homepage "https://github.com/textmatelives/textmate"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "textmate"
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
