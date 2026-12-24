# Written by the release workflow of sgnd/kongkow (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.1.0. Do not edit by hand.
class Kongkow < Formula
  desc "Command-line tool that posts to Telegram, Mastodon, Bluesky and a folder"
  homepage "https://github.com/sgnd/kongkow"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.1.0/kongkow_darwin_arm64.tar.gz"
      sha256 "8b237e86c8968d9f86fecc36ce56d0d32ac11aa68dab102570379f8f3542df73"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.1.0/kongkow_darwin_amd64.tar.gz"
      sha256 "bde15094b1d2dca7fe01daae7d45d5067ef75cc2c78d036642bb383ca214ef79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.1.0/kongkow_linux_arm64.tar.gz"
      sha256 "c9d66f37b542ae7ddd0d142c722deafe84bfb39d68550dffee9876342a28d1cf"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.1.0/kongkow_linux_amd64.tar.gz"
      sha256 "2b9af1f335ee4100d07e4cc349cc3c8e782f50a2086b63c4afc68dc3beb98554"
    end
  end

  def install
    bin.install "kongkow"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kongkow version")
  end
end
