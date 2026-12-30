# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.7.1. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.7.1/trady_darwin_arm64.tar.gz"
      sha256 "7101563bba8dba8a7935332cc1777a72d9edb497fd9dc41033628cfb4edb8bb5"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.7.1/trady_darwin_amd64.tar.gz"
      sha256 "9c7e63159a400087835fe9426c34b2f2a45e85a4a724a50fdb08aee95fd4f42c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.7.1/trady_linux_arm64.tar.gz"
      sha256 "c8209bbf3f0e851bdd5720d3f0672658ca7d43e553f528607d9ef22f08754528"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.7.1/trady_linux_amd64.tar.gz"
      sha256 "2af840329c90d24177d2263dd175faaef2c6ab43888e3528ae140b9aee3482a2"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
