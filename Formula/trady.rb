# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.1.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.1.0/trady_darwin_arm64.tar.gz"
      sha256 "28b1f18e510bbd7dfaf1d2b4dd1e5716c54f9f5be9b159de53928204e6946557"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.1.0/trady_darwin_amd64.tar.gz"
      sha256 "76ba70e1ba6490229c302d77bf9141721cfe55a5f78f4fdc67f2a28fddea080d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.1.0/trady_linux_arm64.tar.gz"
      sha256 "073f1004048218562d469b5329bcc56899fa6ea1aa69521c085abd70c9b1aaf2"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.1.0/trady_linux_amd64.tar.gz"
      sha256 "2d493fde0de0fce199394f3bdf01405569156ccf8af749170dac70067b5c75a4"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
