# Written by the release workflow of sgnd/kongkow (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.2.1. Do not edit by hand.
class Kongkow < Formula
  desc "Command-line tool that posts to Telegram, Mastodon, Bluesky and a folder"
  homepage "https://github.com/sgnd/kongkow"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.1/kongkow_darwin_arm64.tar.gz"
      sha256 "4991c4a130e4f9b78e923f3e7680cce4618db9a1209c8d229a5160f39340684e"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.1/kongkow_darwin_amd64.tar.gz"
      sha256 "a0b0ac167d80d82619578fbb0bed5bb72733979a953be17423e950c1b57eb0d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.1/kongkow_linux_arm64.tar.gz"
      sha256 "91d3c53f71d430cc422302d29d6c2a002323ff0fb366211fd3ebcf9663131f70"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.1/kongkow_linux_amd64.tar.gz"
      sha256 "7c12fba117dcf8fd3d4868de6aee537b2ce929b07eee19fbb5031e67f45a6866"
    end
  end

  def install
    bin.install "kongkow"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kongkow version")
  end
end
