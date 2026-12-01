class Loadout < Formula
  desc "Local environment manager built around explicit desired state"
  homepage "https://github.com/masa-kjm/loadout"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.0/loadout-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "10867b36712be2e3c7d03616f5c3a4743b08979fd9fe88636438168b9e0c565b"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.0/loadout-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "4244fd77af388bd60d4d2a9fd9ba5cf792edfb6f3b960f8075e09b8be86f0f88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.0/loadout-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d096b6cc0a963a7c9a37a1476ff6403609bc23db723339fca2d91d5d5e89bd3"
    end

    on_intel do
      url "https://github.com/masa-kjm/loadout/releases/download/v0.10.0/loadout-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3234787bb0dbcaccbde1ac3ceb65b0df47e0c96e72fdcf63350e3d62aa2c4234"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loadout --version")
  end
end
