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
  version "0.5.2"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-arm64.tar.gz"
      sha256 "1fa61ba0754c0ddd1d197325cc33a13ebee3373fdccdbefbdefde34813deabbe"
    end

    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-macos-x86_64.tar.gz"
      sha256 "39548807fcc6cddd5c0436a2db6df710bb1d921d840a30f7d7312986e18725fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-x86_64.tar.gz"
      sha256 "9539342f77a2639f4de466c8b0ba9295d47ba3cf774c8da1cfba9a634e8d4e1c"
    end

    on_arm do
      url "https://github.com/codedaptive/jin/releases/download/v#{version}/ccjin-v#{version}-linux-arm64.tar.gz"
      sha256 "6161b6864d72e350520b5df7f2193093d3609fd289884824b303b66e67d26846"
    end
  end

  def install
    bin.install "ccjin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccjin --version")
  end
end
