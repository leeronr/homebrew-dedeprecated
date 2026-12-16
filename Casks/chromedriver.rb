cask "chromedriver" do
  arch arm: "arm64", intel: "x64"

  version "159.0.8154.107"
  sha256 arm:   "11c6a23e0ec2d2673f47c2fe2dd03ead70078bc394af1a1c3efb3ebacaef563c",
         intel: "51bddd133343551da52f9fd09582a816d83d9c0408c4714fc5bfaf48e7d37a53"

  url "https://storage.googleapis.com/chrome-for-testing-public/#{version}/mac-#{arch}/chromedriver-mac-#{arch}.zip"
  name "ChromeDriver"
  desc "Automated testing of webapps for Google Chrome"
  homepage "https://chromedriver.chromium.org/"

  livecheck do
    url "https://googlechromelabs.github.io/chrome-for-testing/last-known-good-versions.json"
    strategy :json do |json|
      json.dig("channels", "Stable", "version")
    end
  end

  conflicts_with cask: "chromedriver@beta"
  depends_on :macos

  binary "chromedriver-mac-#{arch}/chromedriver"

  zap :not_required
end
