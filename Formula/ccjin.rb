# Homebrew formula for Code Chi Jin (ccjin).
#
#   brew install codedaptive/codechi/ccjin
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccjin < Formula
  desc "Runs a repository's tests and builds and keeps a receipt of each run"
  homepage "https://github.com/codedaptive/jin"
  license "MIT"
  version "0.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "ccjin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccjin --version")
  end
end
