class Icongrabber < Formula
  desc "Extract high-quality icons from macOS applications"
  homepage "https://github.com/macadmins/icongrabber"
  url "https://github.com/macadmins/icongrabber/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "e6ee9d2187d15a39313392680b965170a49b3a3eb3bf4b9997791d9dd77ce45e"
  license "Apache-2.0"

  depends_on macos: :sequoia

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icongrabber --version")
  end
end
