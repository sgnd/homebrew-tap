# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.8.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.8.0/trady_darwin_arm64.tar.gz"
      sha256 "643c03fa1ab5844b6a54c40bca5a7d8f88843bfc8f2a72861b7be057036c36b3"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.8.0/trady_darwin_amd64.tar.gz"
      sha256 "75922f1fb962df188dbab7b8841e90261c3fd5f6e89ae7a9ccfc2efc00ce3057"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.8.0/trady_linux_arm64.tar.gz"
      sha256 "00bf3aabd1bb2a55bea5516626fa7eca063e29c304901f120e73bca72f6d484b"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.8.0/trady_linux_amd64.tar.gz"
      sha256 "ab31409f8ac8c1d4185416e3b30b1ce0043aecbbc2c0cdf016716662a3fe126e"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
