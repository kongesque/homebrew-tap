class LineCli < Formula
  desc "Unofficial LINE client for personal accounts"
  homepage "https://github.com/kongesque/line-cli"
  version "0.9.0"
  license "MIT"

  on_arm do
    url "https://github.com/kongesque/line-cli/releases/download/v0.9.0/line-darwin-arm64.tar.gz"
    sha256 "c6fe02970f95287e62ac3cdc6fa8d18159b427d2cb1471566654fea7c255b326"
  end

  on_intel do
    url "https://github.com/kongesque/line-cli/releases/download/v0.9.0/line-darwin-amd64.tar.gz"
    sha256 "51d94dfaa812a214caf86ffff94fdf97bc0aac1bb4f067ff7a882cda29ba0f5e"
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
