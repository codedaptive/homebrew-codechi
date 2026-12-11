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
  version "0.9.5"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-arm64.tar.gz"
      sha256 "dd8c6e06d3fe12bd7fe949eea2ed4d1633febaa8188bcae252b30e4f36f758e5"
    end

    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-x86_64.tar.gz"
      sha256 "515b6e4e3dff5555e5cc161674102836d17825571b167089c78cacebdd6d7d1b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-x86_64.tar.gz"
      sha256 "12f80156c6bb97abf74f1100ce9182c1d7ff89804a88945aeddcc39163de7329"
    end

    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-arm64.tar.gz"
      sha256 "21d012deb63e75fa26f3d5f9d318d137e4e06d73fb4f653a697477c6d311b0e9"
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
