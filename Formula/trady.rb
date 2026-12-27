# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.7.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.7.0/trady_darwin_arm64.tar.gz"
      sha256 "c67a0d99b06dd88d9e004044c17961ff9893e059c19b06f638670e1bb3caf516"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.7.0/trady_darwin_amd64.tar.gz"
      sha256 "dff9d27cab8eca2b93b0f82d1deeee79f1c9775803b4d9bd33fa6b45622545e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.7.0/trady_linux_arm64.tar.gz"
      sha256 "94853ec50c7d8a542ba878de7db60bb196381d99b8bad8ad5f064903131f5dc2"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.7.0/trady_linux_amd64.tar.gz"
      sha256 "c9bd0725cb4bcb3ae469cc45de5136add1a00ebe63ba6cd6a2c087c422f151fe"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
