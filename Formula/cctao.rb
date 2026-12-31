# Homebrew formula for Code Chi Tao (cctao).
#
#   brew install codedaptive/codechi/cctao
#
# The version and the three sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Cctao < Formula
  desc "Checks code against the rules a repository has chosen"
  homepage "https://github.com/codedaptive/tao"
  license "MIT"
  version "1.2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-arm64.tar.gz"
    sha256 "d2570e3cae5dabe8e172e35573f1b72d1fc2d3cb990a34e83117f295dd1e2f6d"
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-x86_64.tar.gz"
      sha256 "44b810aa481a088ca10ffbde774413869d70369b0adb387786ef3a61528ebb9d"
    end

    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-arm64.tar.gz"
      sha256 "ec166d767fed7384db78a6a7a0308024df40b9a771e5ca94cdb5c45350eabb27"
    end
  end

  def install
    bin.install "cctao"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctao --version")
  end
end
