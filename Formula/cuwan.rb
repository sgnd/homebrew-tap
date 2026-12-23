# Written by the release workflow of sgnd/cuwan (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.0.1. Do not edit by hand.
class Cuwan < Formula
  desc "Local command-line tool for grid trading bots on crypto exchanges"
  homepage "https://github.com/sgnd/cuwan"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.1/cuwan_darwin_arm64.tar.gz"
      sha256 "5b751592bb72291a1856df6442c0ea5d2e63cfe0f1313e8928545b2c683af16a"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.1/cuwan_darwin_amd64.tar.gz"
      sha256 "9844ee8f7d398774c63b492cd8c7d4d61540eef9ea66f7db773419949afd431d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.1/cuwan_linux_arm64.tar.gz"
      sha256 "c55aef160d465eaf169537ec3fcc90af4f69c198b6a9e0a2d6bbc66370f119d1"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.1/cuwan_linux_amd64.tar.gz"
      sha256 "56a1712627d375134ef1654c76bd661a01cef5787d56bdd82757a44416724d3c"
    end
  end

  def install
    bin.install "cuwan"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cuwan version")
  end
end
