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
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-arm64.tar.gz"
      sha256 "4dee0a78efed2861ed09e43a9579e3dbd8f73a3808b5c58e3a796ee98ccbb374"
    end

    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-x86_64.tar.gz"
      sha256 "7560497d08bbab16f2efd0339d2b786663896c3a22df721c4f5f7342d0468be8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-x86_64.tar.gz"
      sha256 "2bc6ad48e972b5830976980a9330154202502a75c40d4e3c06e99ed79b433f27"
    end

    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-arm64.tar.gz"
      sha256 "02cc193a97a8629d8efd951bb49bc605677275abf491ffb559615e396f1a38fb"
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
