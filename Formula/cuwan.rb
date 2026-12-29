# Written by the release workflow of sgnd/cuwan (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.0.2. Do not edit by hand.
class Cuwan < Formula
  desc "Local command-line tool for grid trading bots on crypto exchanges"
  homepage "https://github.com/sgnd/cuwan"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.2/cuwan_darwin_arm64.tar.gz"
      sha256 "f85d2dd76362646799f3fcc9a0e910d5dbccf73f3c94db2c079fb0fa8c237c47"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.2/cuwan_darwin_amd64.tar.gz"
      sha256 "fc746ca2147d0f18c7b1356a5d84857f531aa70526b72c6a731c1e6ff874e914"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.2/cuwan_linux_arm64.tar.gz"
      sha256 "9da5b1a30261015cad1aa133dda9a4f888b9686e49a314ac581cbab028b45d56"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.2/cuwan_linux_amd64.tar.gz"
      sha256 "32894fd05667997c7f6d3018d57cd8f09a1eb2c8850e4d91f39f2c3448430540"
    end
  end

  def install
    bin.install "cuwan"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cuwan version")
  end
end
