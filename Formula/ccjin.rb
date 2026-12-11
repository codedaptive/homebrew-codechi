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
  version "0.5.7"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-arm64.tar.gz"
      sha256 "bd1767793b41e6c363c38e3abe671661f7e9a322fd4410943054d124adee4e29"
    end

    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-x86_64.tar.gz"
      sha256 "bdb0fcc689035c3c4b0bddea373a17569c83938b8047e645b4fa84d8c59662b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-x86_64.tar.gz"
      sha256 "825459be203051f0600f87140271934b3e0b7e05e295c26f8db3118144c870df"
    end

    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-arm64.tar.gz"
      sha256 "ab4c6f7fc8c885a5f6db01c97409cc0f9b7dc9d94fd05374b650d75a077d590f"
    end
  end

  def install
    bin.install "ccjin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccjin --version")
  end
end
