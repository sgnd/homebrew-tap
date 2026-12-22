# Written by the release workflow of sgnd/kongkow (scripts/homebrew-formula.sh)
# from the signed checksums.txt of v1.0.0. Do not edit by hand.
class Kongkow < Formula
  desc "Command-line tool that posts to Telegram, Mastodon, Bluesky and a folder"
  homepage "https://github.com/sgnd/kongkow"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.0.0/kongkow_darwin_arm64.tar.gz"
      sha256 "afbf0e5b7efd557120cdea01fa6b395938658c0113232744e02ad6f7efc1ab15"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.0.0/kongkow_darwin_amd64.tar.gz"
      sha256 "c75c3541c2c062511fd9a48e885d22e08b4ddc108393914826672282ccb2f3a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/kongkow/releases/download/v1.0.0/kongkow_linux_arm64.tar.gz"
      sha256 "5cbc31a6531760b0af5acbd686738cbc4726f856c2888ff34ba65ef91ecf4c89"
    end
    on_intel do
      url "https://github.com/sgnd/kongkow/releases/download/v1.0.0/kongkow_linux_amd64.tar.gz"
      sha256 "902e165776061649a7e77da33b38e0f2a5f20b11c1c4535c9acf454474e4a059"
    end
  end

  def install
    bin.install "kongkow"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kongkow version")
  end
end
