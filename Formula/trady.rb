# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.6.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.6.0/trady_darwin_arm64.tar.gz"
      sha256 "1d143dc2152ecfcb3b1aacd924308d5ca3af364a50a7bc56c58db4087b72f6ff"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.6.0/trady_darwin_amd64.tar.gz"
      sha256 "7e19f624a75b1e1f43788a7ddec4fd3107e8ecbf63a06c1d27a185efc06eb9dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.6.0/trady_linux_arm64.tar.gz"
      sha256 "8bce1b2a05e989d10416621fc7fa7955a4df116be67f30bb131cd53a63e3a95e"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.6.0/trady_linux_amd64.tar.gz"
      sha256 "b4e1f29e4ef4e2755cc2a09081df25d51f69a54dddfa72d2fa0e977334afcf89"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
