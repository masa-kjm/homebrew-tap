class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.2/loadout-v0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "d54bbff18d3570faf24b7dddb5b700b881a557742084c05b0ebe39a0d8f86e9a"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.2/loadout-v0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "eb8f12fee73a802c39b5db889cb201cf06d1e1b0344801210f9fc9f54d654028"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.2/loadout-v0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "782d6431c4b5793af96d20b318c020a8328771035599d7127ddbd6a0d89e23be"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.2/loadout-v0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c6ef3defc6a3898aa5ebee94e3d21326c46bfba653e65d41732416e48b30b41"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
