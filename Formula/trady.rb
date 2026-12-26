# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.5.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.5.0/trady_darwin_arm64.tar.gz"
      sha256 "9041be63e31159c6da96f756c78e30d778e02e4ba7b6df2f81e1beefe7e74b7e"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.5.0/trady_darwin_amd64.tar.gz"
      sha256 "7e1159b24f72846cbc04cc82b4f30470452fa9e4c54d0b633b126ee8c31e5ada"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.5.0/trady_linux_arm64.tar.gz"
      sha256 "077b4e9efca44e2a95a6e8ad6ca41e3b07e62b9ccb7c6d8be20f2adb518b6ae5"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.5.0/trady_linux_amd64.tar.gz"
      sha256 "a3b724675cd48a7e289c92e9f455d37e124eb330e6578e7053fdce3048743318"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
