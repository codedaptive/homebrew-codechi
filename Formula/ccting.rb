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
  version "0.0.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-x86_64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "ccting"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccting --version")
  end
end
