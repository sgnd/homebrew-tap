# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.4.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.4.0/trady_darwin_arm64.tar.gz"
      sha256 "311420f8ec34dedd3a2ea4c4043651824c9280cb0fea931c4cf75a4db108f9b7"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.4.0/trady_darwin_amd64.tar.gz"
      sha256 "84cfd0aaf75475fecd248aedc73c9a5ec4d44b74e5bab357e5a6c8e229fde5dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.4.0/trady_linux_arm64.tar.gz"
      sha256 "5ff3c402a9aa11d41b34882f9cc89646740f5ff6d99659a7c9cc0fb5589dfedf"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.4.0/trady_linux_amd64.tar.gz"
      sha256 "9cd6022a0b35cb46b1b0c78af80113ac04038faa052aeb47457f42dcaf8fb506"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
