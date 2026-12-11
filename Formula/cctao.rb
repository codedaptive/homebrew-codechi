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
  version "0.7.5"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-arm64.tar.gz"
      sha256 "b1df872a4334adf5415d6592975391aa9b501837c238c511175da4652f5f5c13"
    end

    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-macos-x86_64.tar.gz"
      sha256 "68df628a04857815262fa2f40dc778f884bde95185e4d2d8e86cbb4e5f4daf3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-x86_64.tar.gz"
      sha256 "73d1e83fafb12088a67c7f91a69f4c7de79b50ed93b22ad12416815493cefd3b"
    end

    on_arm do
      url "https://github.com/codedaptive/tao/releases/download/v#{version}/cctao-v#{version}-linux-arm64.tar.gz"
      sha256 "3730dec7c96ccba8df652696ea316a121fab8527c407d13edd0ea6425346205f"
    end
  end

  def install
    bin.install "cctao"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cctao --version")
  end
end
