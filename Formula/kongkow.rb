# Written by the release workflow of sgnd/kongkow (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.2.0. Do not edit by hand.
class Kongkow < Formula
  desc "Command-line tool that posts to Telegram, Mastodon, Bluesky and a folder"
  homepage "https://github.com/sgnd/kongkow"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.0/kongkow_darwin_arm64.tar.gz"
      sha256 "cf83668b768e92f236ee164e7d03f1bdec6bd9373e66139d9e1a22bc2b296aa0"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.0/kongkow_darwin_amd64.tar.gz"
      sha256 "153576ce9c71780fcda7b749944382f9e6c88b242f5d27dc4dd3a22700cde42f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.0/kongkow_linux_arm64.tar.gz"
      sha256 "5db0ce418b02c2decb839a6c137713787808de5ac6cd26435d705ceb987fae8a"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.2.0/kongkow_linux_amd64.tar.gz"
      sha256 "cdd0178ff5ee35ce7a453da7da5b38f44003d1082edb1ece102405c02f70b33e"
    end
  end

  def install
    bin.install "kongkow"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kongkow version")
  end
end
