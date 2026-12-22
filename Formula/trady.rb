# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.0.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.0.0/trady_darwin_arm64.tar.gz"
      sha256 "74d50bd9d0fcdf5a9900986bb72442de313310fcb5f0bc0c4ee8dd7e3dde1e27"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.0.0/trady_darwin_amd64.tar.gz"
      sha256 "cb94ba65461f56ec6327eb3e51659ad58cf933113b7f730b4251287c5ddbb8a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.0.0/trady_linux_arm64.tar.gz"
      sha256 "eab2dba8cac222dfaba1d334a06dd222a632dfdf5cefd48a401656691cba2bfc"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.0.0/trady_linux_amd64.tar.gz"
      sha256 "d2d6833d3a715b38ce9aa5732c3d8cf76b919ad30e6e0d094548e16bc9d47173"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
