class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.3/loadout-v0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "1a3a9d395eb305ee5546bc7176876334d5028b6b882adab9f14c20bd012a54a1"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.3/loadout-v0.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "da7ceef056d3371854e89d6b22039b612c15b71c778e18713394dd06114a8bf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.3/loadout-v0.10.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ad61019e3f11b895af68cc7c286fc0f0a641bd3616ae85fde769c9354457ef5"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.3/loadout-v0.10.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b829029bf260495da3b41a7ef4dc7a966606458763eddaa7a74314143153326"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
