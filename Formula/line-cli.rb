class LineCli < Formula
  desc "Unofficial LINE client for personal accounts"
  homepage "https://github.com/kongesque/line-cli"
  version "0.9.1"
  license "MIT"

  on_arm do
    url "https://github.com/kongesque/line-cli/releases/download/v0.9.1/line-darwin-arm64.tar.gz"
    sha256 "dd32917d3ff6dcc72b29f066790e3a1e772e276fbb1051191f168de1c6906cc5"
  end

  on_intel do
    url "https://github.com/kongesque/line-cli/releases/download/v0.9.1/line-darwin-amd64.tar.gz"
    sha256 "4390264265caf00ce9eff32bbf3c4d265ebbb8ea798744cd4e765833cf85daba"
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
