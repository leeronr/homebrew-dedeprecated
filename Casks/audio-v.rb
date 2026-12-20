cask "audio-v" do
  version "0.4.51"

  on_arm do
    sha256 "94f61477aeb393310f9b8b5a77d78ee159dc83bad564d66c0dca0c3d34b02000"

    url "https://github.com/DRAZY/Audio-V/releases/download/v#{version}/Audio-V-#{version}-mac-arm64.dmg"
  end
  on_intel do
    sha256 :no_check

    url "https://github.com/DRAZY/Audio-V/releases/download/v#{version}/Audio-V-#{version}-mac-universal.dmg"
  end

  name "Audio-V"
  desc "Audio quality and integrity analysis workstation"
  homepage "https://github.com/DRAZY/Audio-V"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Audio-V.app"
end
