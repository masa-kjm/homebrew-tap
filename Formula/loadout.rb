class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.9.0/loadout-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "49afca1bd0be5daa7a541767e93d3ac26a000018471e011140d17f120c8d6688"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.9.0/loadout-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "719adef9371705986d49abe50cda8868cc1fd9204bf7aeb6d39ec7fe2062baeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.9.0/loadout-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3d9f870ac0485ac037d876c777c9209eecd57f6ef5cd9262da23cf686a2c7ec"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.9.0/loadout-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a89bf652b51880426bac61f0bc177afe719311b97ecc9475dc129192cf580307"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
