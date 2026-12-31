# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.9.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.9.0/trady_darwin_arm64.tar.gz"
      sha256 "be153d2551ab256139148b5fbb6c36f862939541b5b7297611595cfdfe617545"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.9.0/trady_darwin_amd64.tar.gz"
      sha256 "9e2d35ff48d2b95220878e87a2e0fc1a0160352ba4d2d2388dde13f608031102"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.9.0/trady_linux_arm64.tar.gz"
      sha256 "3229ab494670a7261594a5de1d491582c86d48a2fc1863a90d3ed4a88f2ab78d"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.9.0/trady_linux_amd64.tar.gz"
      sha256 "34c94a44b779e07eb8ddcba62718d4b26a693bd687cb734ba70f87586216c937"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
