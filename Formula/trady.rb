# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.3.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.3.0/trady_darwin_arm64.tar.gz"
      sha256 "f4e0ffa4b1fc74e8014b9f42b00b071996edf65e6c0fa999532f883fc02b7417"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.3.0/trady_darwin_amd64.tar.gz"
      sha256 "11877809cb2d416c6ab5ed64009f6b46e6a49ff1b91d455eefe533024a6b727a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.3.0/trady_linux_arm64.tar.gz"
      sha256 "703b10bffa53fa08f00ca3d94f39843aa618e69f292b324d2c5fe7fc0a12de52"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.3.0/trady_linux_amd64.tar.gz"
      sha256 "320fd573f491f1ec9128195ffb01c195dcd14ded4d9d623b7b98d44c68d8242f"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
