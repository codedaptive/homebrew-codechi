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
  version "1.3.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-arm64.tar.gz"
      sha256 "e4046fcee6ee8e98b935342d7bbcd402994a7707701a40565f1742c9d061c116"
    end

    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-x86_64.tar.gz"
      sha256 "d914e3dd53b7c7ddc0e745f7b9527fd8958e3305ddb679af3429cae1184e309e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-x86_64.tar.gz"
      sha256 "fb867d723d48ad25a895850bac3349bd1b21650db77dfb6b888304bceb90cb7e"
    end

    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-arm64.tar.gz"
      sha256 "f5a0ec5b76940b3c56287bfd80c3edcf1b4ddd3136401ba6408020ff305f35ae"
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
