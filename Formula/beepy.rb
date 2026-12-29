# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.3.0/beepy-darwin-arm64.tar.gz"
      sha256 "3409268fbf382330ca9132f0e8e1fcda42b14cf4fc39b2f19a97974c596b9d1c"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.3.0/beepy-darwin-x64.tar.gz"
      sha256 "40a48a0886972a3d73c583ab51799b3fd37becfa45aea62b7b7d5da81bc41d3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.3.0/beepy-linux-arm64.tar.gz"
      sha256 "91f8ca673162aacf2a0e98d548ccca8c864aef318f1e68a5eae8fbcf6637b215"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.3.0/beepy-linux-x64.tar.gz"
      sha256 "ebc3e480995a076f1d5457d4473740043dd4ef2c24dbdc5d7d9e274c11d6572e"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
