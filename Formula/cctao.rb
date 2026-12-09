# Homebrew formula for Code Chi Tao (cctao).
#
#   brew install codedaptive/codechi/cctao
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Cctao < Formula
  desc "Checks code against the rules a repository has chosen"
  homepage "https://github.com/codedaptive/tao"
  license "MIT"
  version "0.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "cctao"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctao --version")
  end
end
