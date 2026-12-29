class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.12.0/loadout-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "390ba6a9d9d3b5dab4a92278cfcfdc622741043d6d7e9cf943ef59aa0c004af3"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.12.0/loadout-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "e7c04c6e5b4c7a2c4cd8a71a6a9d15b1ef302de0a3dd8ec1524949767b94db5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.12.0/loadout-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee45a81ea5a2a207a9a3692d7563d19357c2e7e28c74f8cc44341b6c41cdacdb"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.12.0/loadout-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3cffa2ef2ac617fdadb944ecf502ff4a37aab05087e320d6d233ef84b15e6afa"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
