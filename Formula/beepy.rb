# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.2.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.0/beepy-darwin-arm64.tar.gz"
      sha256 "69db9fd34db6133b2139cf5efc28178078558750108c9901bc338af58777fae0"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.0/beepy-darwin-x64.tar.gz"
      sha256 "c526366fe562ee740885ef645c1ba5cbcec75faf0e0d9ca752c02a546d7da0f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.0/beepy-linux-arm64.tar.gz"
      sha256 "2223140841fd431b9fd48296cf12d22abc5a60865e8fba76ad3929642bcfd6e6"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.0/beepy-linux-x64.tar.gz"
      sha256 "73277869b0b3ebf9f53782a6c149c25d86dcffc5e9795ca3950f90e1a8e8b5ce"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
