class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.1/loadout-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "67048ad0a2304060b3a5cdec80a879528b5ff52668666079f12bf3a8f8239670"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.1/loadout-v0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "de9206be2baf0058c750ee0e4e652ef3f3c307a2f01aeeea8f4ea5020e45ed90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.1/loadout-v0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0e4546136fd1cd4d7b99ebbe4cb39ead1e68879078b652c1618136c5bf3f374"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.1/loadout-v0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3cc46f98356a34cadff2ec3658a01503b31fda912b32274d023cf8e068ef708"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
