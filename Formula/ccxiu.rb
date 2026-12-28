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
  version "1.0.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/codedaptive/xiu/releases/download/v#{version}/ccxiu-v#{version}-macos-arm64.tar.gz"
    sha256 "d262bd48c8c6bbb3cabc52deffbdd3c32ad54bc06c13670be64e9c9165e8567d"
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/xiu/releases/download/v#{version}/ccxiu-v#{version}-linux-x86_64.tar.gz"
      sha256 "e01ed7adf15ff0f6d5c7e111fe023f049da8676c1e983279c63e5d984a13e42c"
    end

    on_arm do
      url "https://github.com/codedaptive/xiu/releases/download/v#{version}/ccxiu-v#{version}-linux-arm64.tar.gz"
      sha256 "8c696e37f3b7c02228823f3d2dba1f466cf6eb55ca2df5ab5523127cff750a4d"
    end
  end

  def install
    bin.install "ccxiu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccxiu --version")
  end
end
