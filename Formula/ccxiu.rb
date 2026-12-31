# Homebrew formula for Code Chi Xiu (ccxiu).
#
#   brew install codedaptive/codechi/ccxiu
#
# The version and the three sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccxiu < Formula
  desc "Refactor source code across languages"
  homepage "https://github.com/codedaptive/xiu"
  license "MIT"
  version "1.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/codedaptive/xiu/releases/download/v#{version}/ccxiu-v#{version}-macos-arm64.tar.gz"
    sha256 "dd4d7d8e175cf9a29da0043b538ff4e3cfd67b14bce56f1ec9a32e7e26417441"
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/xiu/releases/download/v#{version}/ccxiu-v#{version}-linux-x86_64.tar.gz"
      sha256 "9782e759ad57611b19883875101dbf1f110a58c7098ea68368110e2194c5d5ba"
    end

    on_arm do
      url "https://github.com/codedaptive/xiu/releases/download/v#{version}/ccxiu-v#{version}-linux-arm64.tar.gz"
      sha256 "07e6f98e6e01cd80e10f86011ee35efdbad066a8ce95f0e2cc0f0108f7c33015"
    end
  end

  def install
    bin.install "ccxiu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccxiu --version")
  end
end
