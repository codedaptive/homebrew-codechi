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
  version "0.5.5"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-arm64.tar.gz"
      sha256 "3c437f2f9061b16c6847ed0cddcfa53b265dcf1e67660f71d69b80e9e7ddb636"
    end

    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-x86_64.tar.gz"
      sha256 "763d1cd87ba35d1db98c9efa095a2663f95040c6f1cc6c25a59d1f77fcdbc4c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-x86_64.tar.gz"
      sha256 "3fd4ad662e1b949ce737ec986ff9f4c606496e9e6edb31da1475003891977366"
    end

    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-arm64.tar.gz"
      sha256 "ae2a024a4ed5c5eecc0250175633ed521ea1f179a116762c2979d82272d381a7"
    end
  end

  def install
    bin.install "ccjin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccjin --version")
  end
end
