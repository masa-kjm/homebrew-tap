class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.1/loadout-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "668b3b866652c688da302aa14fc282e9977c75aa599604aeb6ed3be5d1165eba"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.1/loadout-v0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "560293aa43703ae9c039b1ac074bf33361c40591925087e780bedf8580b99054"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.1/loadout-v0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "139f980dd5200124e2a274978d549bef498d975a3558af84d5e50a6f933a09a3"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.1/loadout-v0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "082a6b754c858747364039d3f672278f6f2cfc7eba456fd5d614d703e14fcc5d"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
