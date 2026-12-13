class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.0/loadout-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "29485d59e11faac2697207a9a424aab8f0da0f29fadeadc7dc73731344579706"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.0/loadout-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "3a41841fc5561a59823cc1753ddd95a5b8000ea0864882613f71b0ac019ecd27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.0/loadout-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23dbe6e36c430eaf65f2a12b247ac8f92981f50be68e34eac687ec3419a0791b"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.11.0/loadout-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba0ebfcd005f01a7ebb41240f52e6ad5eb8c47d803a1d3aa376d47bbc1d3a605"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
