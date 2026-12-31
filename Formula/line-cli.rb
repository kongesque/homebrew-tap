class LineCli < Formula
  desc "Unofficial LINE client for personal accounts"
  homepage "https://github.com/kongesque/line-cli"
  version "0.9.2"
  license "MIT"

  on_arm do
    url "https://github.com/kongesque/line-cli/releases/download/v0.9.2/line-darwin-arm64.tar.gz"
    sha256 "c6f39090416d0ec05efb92ac9bb0679fc17b113739438ddaa13df0a160ca71d3"
  end

  on_intel do
    url "https://github.com/kongesque/line-cli/releases/download/v0.9.2/line-darwin-amd64.tar.gz"
    sha256 "bb86213a7a81ef28bc4664220b2cc410b3dd2bad2687a9bb0bc40c44a68e3a5e"
  end

  livecheck do
    url "https://github.com/kongesque/line-cli/releases"
    regex(%r{href=.*?/releases/tag/v?(\d+(?:\.\d+)+)}i)
  end

  depends_on :macos

  def install
    bin.install "line"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/line version")
  end
end
