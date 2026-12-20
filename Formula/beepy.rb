# Generated from the release's SHA256SUMS by scripts/formula.ts in beepyio/beepy-cli; do not edit by hand.
class Beepy < Formula
  desc "Send posts and asks from the command line to you and your team in the Beepy app"
  homepage "https://github.com/beepyio/beepy-cli"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.0/beepy-darwin-arm64.tar.gz"
      sha256 "24da76a1536e9abb015d73149fc5b556e12234d9dc32143f733c5b54b2fd0ce9"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.0/beepy-darwin-x64.tar.gz"
      sha256 "327726590c115b9d83f6ea9cc3943b679dabfb5b6eafd997a50fc5668f3a8ec0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.0/beepy-linux-arm64.tar.gz"
      sha256 "cde3a526da6013e603f213d87ba4b9aaa57a9855c5083119142429e8076c5e9d"
    end
    on_intel do
      url "https://github.com/beepyio/beepy-cli/releases/download/v0.1.0/beepy-linux-x64.tar.gz"
      sha256 "c586ae4987ee09019f0a1dc2d23b8ff26c28d1ad9b544c5dc9ad2366fe55525d"
    end
  end

  def install
    bin.install "beepy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beepy --version")
  end
end
