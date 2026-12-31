# Homebrew formula for Code Chi Jin (ccjin).
#
#   brew install codedaptive/codechi/ccjin
#
# The version and the three sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccjin < Formula
  desc "Runs a repository's tests and builds and keeps a receipt of each run"
  homepage "https://github.com/codedaptive/jin"
  license "MIT"
  version "2.0.18"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/codedaptive/jin/releases/download/v#{version}/cjin-v#{version}-macos-arm64.tar.gz"
    sha256 "332d607a9545e5cbc64c457be24077e17d81606b95ecbb5cb1cea30f972807dd"
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/cjin-v#{version}-linux-x86_64.tar.gz"
      sha256 "f118b5745e44ea6a370edee8e4e255b798d06b8af02b86883d857cfe60f8f3b1"
    end

    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/cjin-v#{version}-linux-arm64.tar.gz"
      sha256 "681c9b8ba24c71613ce298bc5b021f726d1ae18540d342f3a016de3b963b9071"
    end
  end

  def install
    bin.install "cjin"
    bin.install_symlink "cjin" => "ccjin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccjin --version")
  end
end
