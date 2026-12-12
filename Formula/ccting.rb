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
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-arm64.tar.gz"
      sha256 "5e693354d15f1f7d011c2ddd1b0d5428ecbda6d8cf792c22980dcf14293395d7"
    end

    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-x86_64.tar.gz"
      sha256 "75bf301d2b7125c24f7f8843f2a82d2d4eced473775505492bef5d19bbd6de7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-x86_64.tar.gz"
      sha256 "513b437dc4bf837362db279e76eeeb58f4e13d5bd3180e074bf2587891ff4d93"
    end

    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-arm64.tar.gz"
      sha256 "7d3116d70a62da898b911c4b4c76f3f634f29e59874b68b90200f0799f0c04cc"
    end
  end

  def install
    bin.install "ccting"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccting --version")
  end
end
