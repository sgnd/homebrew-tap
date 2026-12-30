# Written by the release workflow of sgnd/cuwan (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.0.3. Do not edit by hand.
class Cuwan < Formula
  desc "Local command-line tool for grid trading bots on crypto exchanges"
  homepage "https://github.com/sgnd/cuwan"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.3/cuwan_darwin_arm64.tar.gz"
      sha256 "12e435ab6e01634bcf7d5a748a43347cdf18ef3e5eb472e790986032af81cdf2"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.3/cuwan_darwin_amd64.tar.gz"
      sha256 "39fc31c81faa31eb9c7a0b1d428e85b0216c02b06ab72fc88418952df6523ec5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.3/cuwan_linux_arm64.tar.gz"
      sha256 "01e32482c737505ec3aacd846e15c6aaf78514a7f1bbeb8a25f565cf7e2c71d3"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.3/cuwan_linux_amd64.tar.gz"
      sha256 "63a984af0d77eb4a3e41bb1d381362bd6f80c253a4fdd34dade985532b4328a6"
    end
  end

  def install
    bin.install "cuwan"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cuwan version")
  end
end
