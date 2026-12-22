# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.1.3"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.3/beepy-darwin-arm64.tar.gz"
      sha256 "9fd390488f45192b31e5cec722aa05d1f5570558e1bfd846eed91db94fec8b74"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.3/beepy-darwin-x64.tar.gz"
      sha256 "2f919c0b227663f57f7934d586f411e724e14dc7060fcc62f1bb5f28eb6ba63f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.3/beepy-linux-arm64.tar.gz"
      sha256 "ce9f755e93c891387554d9b1ca85e361cd776ede7ea9447ff3946e0a34c9d146"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.3/beepy-linux-x64.tar.gz"
      sha256 "c6c9141f0de131e335dadc7c8c9b2206ece8e437787aac30db3bca25a946b556"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
