# Written by the release workflow of sgnd/trady (scripts/homebrew-formula.sh)
# from the checksums.txt of v1.2.0. Do not edit by hand.
class Trady < Formula
  desc "Turn long recordings into short captioned clips on your own machine"
  homepage "https://github.com/sgnd/trady"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.2.0/trady_darwin_arm64.tar.gz"
      sha256 "fd3a8624aecac3de1a12f23c399fe1f4939c98ef073637f66b4dddc143c83c2c"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.2.0/trady_darwin_amd64.tar.gz"
      sha256 "70c2907474665f61a9fb76c6d85856e427a82e40a2af5f941f4a7baa6d12b90c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sgnd/trady/releases/download/v1.2.0/trady_linux_arm64.tar.gz"
      sha256 "5b7f62a333c2a0e2dd2ab57293a6e2098adb4acd1f3b396f0947cbcdf644b4ad"
    end
    on_intel do
      url "https://github.com/sgnd/trady/releases/download/v1.2.0/trady_linux_amd64.tar.gz"
      sha256 "f144a15c640a923113a192c2fccef122b9237b451c036e923167fa26d9b4c35c"
    end
  end

  def install
    bin.install "trady"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/trady version")
  end
end
