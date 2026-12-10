# Homebrew formula for Code Chi Ting (ccting).
#
#   brew install codedaptive/codechi/ccting
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccting < Formula
  desc "Code intelligence for a repository: finds symbols, callers and what a change affects"
  homepage "https://github.com/codedaptive/tessera"
  license "MIT"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-arm64.tar.gz"
      sha256 "743ac6da25cbe7f662b2e74a80054792a605d2fd2d2b37a5b373985a1933b091"
    end

    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-x86_64.tar.gz"
      sha256 "ed4e590fd738afd50bf882db27adee142e743b28b4252dea5bb6274d07e1c0b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-x86_64.tar.gz"
      sha256 "68369fefe5d6af6bbd7af4153c53825b066fcaef43f1bfb1a7da46c31e2d8453"
    end

    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-arm64.tar.gz"
      sha256 "924bb1870bc5ff424bd2e3fd0dab040b19d3f68c14957c5f0ce5145c666b1c50"
    end
  end

  def install
    bin.install "ccting"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccting --version")
  end
end
