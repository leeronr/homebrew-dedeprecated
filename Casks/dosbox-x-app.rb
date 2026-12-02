cask "dosbox-x-app" do
  arch arm: "arm64", intel: "x86_64"

  version "2026.12.01"
  sha256 arm:   "e385123cfcba32b843a24c54012a961d6a1b98e9d42144c204f51bc956b9977b",
         intel: "77f83fb139675022ea5956c59aeacd2d7ba12c13030172436a74657afa7c5036"

  version_parts = version.csv
  version_directory = version_parts.first
  version_filename = version_parts.second || version_directory

  url "https://github.com/joncampbell123/dosbox-x/releases/download/dosbox-x-v#{version_directory}/dosbox-x-macosx-#{arch}-#{version_filename}.zip"
  name "DOSBox-X"
  desc "Fork of the DOSBox project"
  homepage "https://dosbox-x.com/"

  livecheck do
    url :homepage
    regex(%r{href=.*?v?(\d+(?:\.\d+)+)/dosbox-x-macosx?-#{arch}[._-]v?(\d+(?:\.\d+)+)\.zip}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        if match[0] == match[1]
          match[0]
        else
          "#{match[0]},#{match[1]}"
        end
      end
    end
  end

  # disable! date: "2026-09-01", because: :fails_gatekeeper_check

  depends_on :macos

  app "dosbox-x/dosbox-x.app"

  zap trash: [
    "~/Library/Preferences/com.dosbox-x.plist",
    "~/Library/Preferences/mapper-dosbox-x.map",
  ]
end
