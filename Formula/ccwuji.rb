# Homebrew formula for Code Chi Wuji (ccwuji).
#
#   brew install codedaptive/codechi/ccwuji
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccwuji < Formula
  desc "Writes version-control history for agent teams, with plain git"
  homepage "https://github.com/codedaptive/wuji"
  license "MIT"
  version "0.9.4"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-arm64.tar.gz"
      sha256 "a1cebbb2f4a9b6b021518258e7b3cd74a421375a8e6a83937473cfc6abbd1793"
    end

    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-macos-x86_64.tar.gz"
      sha256 "880889aa38deb7c73fa318f9b5161a283e1e90fb4e33d71d891352815ae17dd5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-x86_64.tar.gz"
      sha256 "080b4b9f9fefa54a4e812e325dcdea527913743cc8abd82bb4b21fc838d8d09e"
    end

    on_arm do
      url "https://github.com/codedaptive/wuji/releases/download/v#{version}/ccwuji-v#{version}-linux-arm64.tar.gz"
      sha256 "98cbd56bbca7d57b3ac3ec911dda6988853e40af202cc9d84db1771aeafed964"
    end
  end

  def install
    bin.install "ccwuji"
  end

  def caveats
    <<~EOS
      To add the Wuji skill to your agent harnesses (optional):

        ccwuji install --no-place
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccwuji --version")
  end
end
