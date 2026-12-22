# Written by the release workflow of sgnd/cuwan (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.0.0. Do not edit by hand.
class Cuwan < Formula
  desc "Local command-line tool for grid trading bots on crypto exchanges"
  homepage "https://github.com/sgnd/cuwan"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.0/cuwan_darwin_arm64.tar.gz"
      sha256 "9f241f60137b3d878cb89fd5d5a2e7b8b2159ea608d625d4295841b1ac655b88"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.0/cuwan_darwin_amd64.tar.gz"
      sha256 "6845e85eadad262fa5fead2cb87ebda3ac6938ec6c4b9b0178059c0d55909182"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.0/cuwan_linux_arm64.tar.gz"
      sha256 "a30ec9757605eca754888f2e59d5c07bbc2861cbb3d2d446ce632151ed055a0f"
    end
    on_intel do
      url "https://github.com/sgnd/cuwan/releases/download/v1.0.0/cuwan_linux_amd64.tar.gz"
      sha256 "7d5caa374d64008de8fe9405e74f83dcc93e706a353164488566e749a1a0bac7"
    end
  end

  def install
    bin.install "cuwan"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/cuwan version")
  end
end
