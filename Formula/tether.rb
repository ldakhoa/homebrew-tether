class Tether < Formula
  desc "Run Tether's standalone device host and browser UI"
  homepage "https://github.com/ldakhoa/tether"
  url "https://github.com/ldakhoa/tether/releases/download/v0.6.0/tether-cli-tether-0.6.0.tgz"
  version "0.6.0"
  sha256 "f0fcb7a02dae2c068d22a891b5906deeace55553eb064d9487341683701015ca"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "bin", "driver", "web"
    bin.install_symlink libexec/"bin/tether", libexec/"bin/tether-mcp"
    pkgshare.install "LICENSE", "NOTICE", "RUST-NOTICES.txt"
  end

  test do
    assert_equal "tether #{version}", shell_output("#{bin}/tether --version").strip
    assert_match "--web-root", shell_output("#{bin}/tether help serve")
    assert_path_exists libexec/"web/index.html"
    assert_path_exists libexec/"web/THIRD-PARTY-LICENSES.txt"
    assert_path_exists libexec/"driver/Driver/TetherDriver.xcodeproj/project.pbxproj"
  end
end
