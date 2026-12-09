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
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-arm64.tar.gz"
      sha256 "e21f69ce4829b299043d2d65e9ff8d2824503d80fdd508e96a981f6d53cc46e1"
    end

    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-x86_64.tar.gz"
      sha256 "616807e15e9b8610229691e44f0bbfcb97b96870347893b75d4ba9cdeb105486"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-x86_64.tar.gz"
      sha256 "17ee59c29b93c8f8d45194dfb96c33895ce565c1638202374ff8224765189056"
    end

    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-arm64.tar.gz"
      sha256 "dde0738f7603829f2824b4c383ab6a5c3b26ac49d7ba9520c6626aab85e6b041"
    end
  end

  def install
    bin.install "ccjin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccjin --version")
  end
end
