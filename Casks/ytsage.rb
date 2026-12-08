cask "ytsage" do
  version "5.7.8"
  sha256 "3f93be4a26b997b6938aeffd1418ad07b4a08347a830f089b9ad5fab07459834"

  url "https://github.com/oop7/YTSage/releases/download/v#{version}/YTSage-v#{version}-arm64.dmg"
  name "YTSage"
  desc "GUI application for downloading videos from YouTube and other platforms"
  homepage "https://github.com/oop7/YTSage"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "ytsage@beta"
  depends_on arch: :arm64
  depends_on :macos

  app "YTSage-v#{version}.app", target: "YTSage.app"
end
