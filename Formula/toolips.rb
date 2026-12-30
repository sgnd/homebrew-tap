# Written by the release workflow of sgnd/toolips (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.5.1. Do not edit by hand.
class Toolips < Formula
  desc "Command-line tool for PDF, image, QR code and TLS work on your own computer"
  homepage "https://github.com/sgnd/toolips"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.1/toolips_darwin_arm64.tar.gz"
      sha256 "8f77c758900d705261e1189350cdaafd33c8974a06c6e6d70152a36436fffdae"
    end
    on_intel do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.1/toolips_darwin_amd64.tar.gz"
      sha256 "8131fd6e09d0edf4671cb48e081f827da269a3c921098dbbdf918dd073f6ee92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.1/toolips_linux_arm64.tar.gz"
      sha256 "caadc4d08cee25f0389f61f00095380863455667c6e16104d140a50351974eba"
    end
    on_intel do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.1/toolips_linux_amd64.tar.gz"
      sha256 "53c7559fa3307d27890e2855958f742a87e4e9692775b9cef5f406d32e8793ed"
    end
  end

  def install
    bin.install "toolips"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/toolips version")
  end
end
