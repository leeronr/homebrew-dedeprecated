class Sockseek < Formula
  desc "Soulseek client and downloader with a daemon and web UI"
  homepage "https://github.com/fiso64/sockseek"
  url "https://github.com/fiso64/sockseek/releases/download/v4.0.0-beta.12/sockseek_4.0.0-beta.12_osx-arm64.tar.gz"
  sha256 "3648b91184b83a29538368e6b183f4f96183178f23df15453b9f1c89dd3259bf"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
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

  # Only one URL, as `brew bump` can't update separate per-architecture ones.
  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install "sockseek", Dir["*.dylib"]
    bin.install_symlink libexec/"sockseek"
  end

  service do
    run [opt_bin/"sockseek", "daemon"]
    keep_alive successful_exit: false
    # `yt-dlp` and on-complete commands need Homebrew's `PATH`.
    environment_variables PATH: std_service_path_env
    log_path var/"log/sockseek.log"
    error_log_path var/"log/sockseek.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sockseek --version")
  end
end
