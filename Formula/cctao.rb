# Homebrew formula for Code Chi Tao (cctao).
#
#   brew install codedaptive/codechi/cctao
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Cctao < Formula
  desc "Checks code against the rules a repository has chosen"
  homepage "https://github.com/codedaptive/tao"
  license "MIT"
  version "0.7.3"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-arm64.tar.gz"
      sha256 "bf764ba7b2ca4ec34e06d09c6508f20349bd94f720d157c6669372467d220b0b"
    end

    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-x86_64.tar.gz"
      sha256 "0d011a51185a1062d4ed9db951c3f7b22e7fa0e8e5934974d0eba4521dbb7866"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-x86_64.tar.gz"
      sha256 "126c3ab747a76f3df14274083ddd7ab02a485503199c140484d27445e27ef11c"
    end

    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-arm64.tar.gz"
      sha256 "ab417499f88ab7a9e1d6f9eba738eec9ee0e19e8bd35008fd888fb9701201ed8"
    end
  end

  def install
    bin.install "cctao"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctao --version")
  end
end
