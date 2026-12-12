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
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-arm64.tar.gz"
      sha256 "657a3dd7352e97f7d543ed44197d018137a357b427f3e956a50d8ab5fc2553e0"
    end

    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-x86_64.tar.gz"
      sha256 "e875c3a6ce11a1cd3f9b57219a0f10483f99a8d64abd3f6e92074ed2d824fb1b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-x86_64.tar.gz"
      sha256 "7098f7286afa2ff8cf0ef6ad97dedebd39bbb335db521f8dcdf5f1a769a7b577"
    end

    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-arm64.tar.gz"
      sha256 "3de0535efd4649a60af47b8f398b1e15826407c5cbfe305340d7b6c64486be9b"
    end
  end

  def install
    bin.install "cctao"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctao --version")
  end
end
