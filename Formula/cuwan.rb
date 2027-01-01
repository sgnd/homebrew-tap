# Written by the release workflow of sgnd/cuwan (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.1.0. Do not edit by hand.
class Cuwan < Formula
  desc "Local command-line tool for grid trading bots on crypto exchanges"
  homepage "https://github.com/sgnd/cuwan"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.1.0/cuwan_darwin_arm64.tar.gz"
      sha256 "e8341a2f8f44a3618af337aeefafec51a6a32c394a06385f8cfe410c725ea901"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.1.0/cuwan_darwin_amd64.tar.gz"
      sha256 "304f4bdc4054f8a0ef55e3b9700d81e715d41a4fdaee5d8fc76487454bc7c1ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.1.0/cuwan_linux_arm64.tar.gz"
      sha256 "0353375ec4e2560bce814e174719052a99d053bd6dd64e53ee4dc9498c404d08"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.1.0/cuwan_linux_amd64.tar.gz"
      sha256 "77293897c7d3e58a5a734fab3bcb5ca7437a87f6dc1bbcd2905011db785281fe"
    end
  end

  def install
    bin.install "cuwan"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cuwan version")
  end
end
