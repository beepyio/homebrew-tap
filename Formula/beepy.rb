# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.1.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.2/beepy-darwin-arm64.tar.gz"
      sha256 "8b58dbec0532ef99cd50e2dbcbddec133cf5d275762e387832407668457192ab"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.2/beepy-darwin-x64.tar.gz"
      sha256 "70825f5cf91430ef59074b267e45fe65dee55333f311cfc7a68bcb9b457edd3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.2/beepy-linux-arm64.tar.gz"
      sha256 "fc814d1fe495c11352af0be16d58c725f732bf1be0bd89adf76234a65ae2737f"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.2/beepy-linux-x64.tar.gz"
      sha256 "d8deadfc97e33697d2a4d157f21de50bd62ed26cf4dfcf5ec2355e8fd6202c1f"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
