# Written by the release workflow of sgnd/toolips (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.5.2. Do not edit by hand.
class Toolips < Formula
  desc "Command-line tool for PDF, image, QR code and TLS work on your own computer"
  homepage "https://github.com/sgnd/toolips"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.2/toolips_darwin_arm64.tar.gz"
      sha256 "044ff2d4cb4cb8bb89627e5e8c6e28f6260f579aa5cb6c8d5e51284b6aa8a3c9"
    end
    on_intel do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.2/toolips_darwin_amd64.tar.gz"
      sha256 "de44f66493618c80a137a4041cf212b9b4e55187ec623605a55be38eb354a74c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.2/toolips_linux_arm64.tar.gz"
      sha256 "a0285c5ba841806e5e137bfb127817e87a9219235f1ae455ef56236489c87c56"
    end
    on_intel do
      url "https://github.com/sgnd/toolips/releases/download/v1.5.2/toolips_linux_amd64.tar.gz"
      sha256 "fde014ecb04546c14bf0399115817332b508fe763ac35f859176aa0a75fb437d"
    end
  end

  def install
    bin.install "toolips"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/toolips version")
  end
end
