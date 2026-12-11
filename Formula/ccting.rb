# Homebrew formula for Code Chi Ting (ccting).
#
#   brew install codedaptive/codechi/ccting
#
# The version and the four sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccting < Formula
  desc "Code intelligence for a repository: finds symbols, callers and what a change affects"
  homepage "https://github.com/codedaptive/tessera"
  license "MIT"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-arm64.tar.gz"
      sha256 "73bf320806e279f64810e10e1efdf58b46c91ce9e667845bee210cc830813c3b"
    end

    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-macos-x86_64.tar.gz"
      sha256 "051b710da9bc7346bd1ef63468dc7da9eb0b8fbcc2b5fbfad9d7c2cb73f9bd2f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-x86_64.tar.gz"
      sha256 "618e475a8f72f4d2e3a51c15c5e82e8b1fd4dc78fabb9034deda69e43303f1a1"
    end

    on_arm do
      url "https://github.com/codedaptive/tessera/releases/download/v#{version}/ccting-v#{version}-linux-arm64.tar.gz"
      sha256 "6a6020f784a7c1c99725f49174480f9741d52036f309557c46e45286f720e3e8"
    end
  end

  def install
    bin.install "ccting"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccting --version")
  end
end
