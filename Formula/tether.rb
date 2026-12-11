class Tether < Formula
  desc "Run Tether's standalone device host and browser UI"
  homepage "https://github.com/ldakhoa/tether"
  url "https://github.com/ldakhoa/tether/releases/download/cli-v0.2.1/ldakhoa1-tether-0.2.1.tgz"
  version "0.2.1"
  sha256 "af066b002b1c803614f3bd99d9c9c06990b1fabbd8e55ba8d85ec543cb7b9cf8"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "bin", "web"
    bin.install_symlink libexec/"bin/tether", libexec/"bin/tether-mcp"
    pkgshare.install "LICENSE", "NOTICE", "RUST-NOTICES.txt"
  end

  test do
    assert_equal "tether #{version}", shell_output("#{bin}/tether --version").strip
    assert_match "--web-root", shell_output("#{bin}/tether help serve")
    assert_path_exists libexec/"web/index.html"
    assert_path_exists libexec/"web/THIRD-PARTY-LICENSES.txt"
  end
end
