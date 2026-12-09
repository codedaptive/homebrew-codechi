# Homebrew formula for Code Chi Wuji (ccwuji).
#
#   brew install codedaptive/codechi/ccwuji
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccwuji < Formula
  desc "Writes version-control history for agent teams, with plain git"
  homepage "https://github.com/codedaptive/wuji"
  license "MIT"
  version "0.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "ccwuji"
  end

  def caveats
    <<~EOS
      To add the Wuji skill to your agent harnesses (optional):

        ccwuji install --no-place
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccwuji --version")
  end
end
