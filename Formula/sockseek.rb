class Sockseek < Formula
  desc "Soulseek client and downloader with a daemon and web UI"
  homepage "https://github.com/fiso64/sockseek"
  url "https://github.com/fiso64/sockseek/releases/download/v4.0.0-beta.11/sockseek_4.0.0-beta.11_osx-arm64.tar.gz"
  sha256 "2e922df495aa19fa1cf7a081bd7a8b3f3ae68f5d5f60d7e7a1b27217ec016fa8"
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
