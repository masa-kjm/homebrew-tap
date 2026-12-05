class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.10.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.4/loadout-v0.10.4-aarch64-apple-darwin.tar.gz"
      sha256 "a8654a4205847c767ae34a88b3c3a534ad45183b6efff2660ac03ec3d9af39ce"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.4/loadout-v0.10.4-x86_64-apple-darwin.tar.gz"
      sha256 "33aa9680dca3c36cbe7f21a22244467b242399c602cbc02f9e161c238828d8f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.4/loadout-v0.10.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46ba31ddacd6bd1cf4d85ab2333fe92c42ce52979aca33bc5bf95fbf639f6e18"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.4/loadout-v0.10.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e5d291bd0abd3bde7ff31e6baed6f6be1c126c4f80f50252fea65213f722e9f"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
