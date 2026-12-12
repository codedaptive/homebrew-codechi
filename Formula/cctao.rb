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
  version "1.1.1"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-arm64.tar.gz"
      sha256 "20cc3ebe1345f6ca1c2771cb551c2ff3b3eb7ffa42422311981c718cf338cc9c"
    end

    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-x86_64.tar.gz"
      sha256 "7bdd303fdc7c9f96dc8b86c6ddbebb511141ac08742da6a4a014a1cbfdcac955"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-x86_64.tar.gz"
      sha256 "f477fb9ba8bf0f1bcea978fca94c3e670e42c72dbb4a119a0771e0420ce7cf09"
    end

    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-arm64.tar.gz"
      sha256 "ce8e7eb92333d432fb079cb4ede315c15b7db38e3808a48ac86e02e3e91661a8"
    end
  end

  def install
    bin.install "cctao"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctao --version")
  end
end
