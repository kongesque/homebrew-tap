class LineCli < Formula
  desc "Unofficial LINE client for personal accounts"
  homepage "https://github.com/kongesque/line-cli"
  version "0.8.0"
  license "MIT"

  on_arm do
    url "https://github.com/kongesque/line-cli/releases/download/v0.8.0/line-darwin-arm64.tar.gz"
    sha256 "95a791ae7419460cf8b245a8ab1373f4d13d9473a622e7dc728ca59c4080b609"
  end

  on_intel do
    url "https://github.com/kongesque/line-cli/releases/download/v0.8.0/line-darwin-amd64.tar.gz"
    sha256 "48d74d8457272e17d75361ad54f259b343dd8f6c821d9be1b4b52cfbbc381211"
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
