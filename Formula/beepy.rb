# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.2.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.1/beepy-darwin-arm64.tar.gz"
      sha256 "f83477907d32bfee025c54f38098a976b9065d72b3b876e6c481252140dd3d37"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.1/beepy-darwin-x64.tar.gz"
      sha256 "4fe321975750e384543594227e5ddd15f3ce5282e31900ce4b479ef27861a462"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.1/beepy-linux-arm64.tar.gz"
      sha256 "9c0fa19c4f413dde4a044e26b6384d55a3db371da5cae420ea661c107fca2731"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.2.1/beepy-linux-x64.tar.gz"
      sha256 "3a6ebb1f4250ad039f047b5670a16e0900826f5b62e9b727fc926c373318d3e5"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
