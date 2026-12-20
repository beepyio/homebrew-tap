# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.1.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.1/beepy-darwin-arm64.tar.gz"
      sha256 "c49722f4d25948555ef949a1e3731fd37b05c1e20cee809137055ae07052ecf6"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.1/beepy-darwin-x64.tar.gz"
      sha256 "f1299fab92023007ca847492c362f8a9f8433d51abab6863458e527a44f55e57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.1/beepy-linux-arm64.tar.gz"
      sha256 "e809ea5862b883c6acfa5cf40288c5ff5f219fc9b8331f49471d574696e7e1dc"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.1/beepy-linux-x64.tar.gz"
      sha256 "26d058dd22be0dd58d09534d32c8755448ed00c0f3d3a003a4255a0fcedcf2ea"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
