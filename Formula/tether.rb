class Tether < Formula
  desc "Run Tether's standalone device host and browser UI"
  homepage "https://github.com/ldakhoa/tether"
  url "https://github.com/ldakhoa/tether/releases/download/cli-v0.1.0/ldakhoa1-tether-0.1.0.tgz"
  version "0.1.0"
  sha256 "1049288525f312490b367f1adc17fb64598cd0f78635700b262464a9ac078ffd"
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
