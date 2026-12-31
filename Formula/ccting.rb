# Homebrew formula for Code Chi Ting (ccting).
#
#   brew install codedaptive/codechi/ccting
#
# The version and the three sha256 lines are rewritten by scripts/update-formula.sh
# after each release. Do not edit them by hand.

class Ccting < Formula
  desc "Code intelligence for a repository: finds symbols, callers and what a change affects"
  homepage "https://github.com/codedaptive/ting"
  license "MIT"
  version "1.2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/codedaptive/ting/releases/download/v#{version}/ccting-v#{version}-macos-arm64.tar.gz"
    sha256 "22ddeecd87b8ba440bd18744350074047ca2b2a50b073fd6e5c60653ed84feb3"
  end

  on_linux do
    on_intel do
      url "https://github.com/codedaptive/ting/releases/download/v#{version}/ccting-v#{version}-linux-x86_64.tar.gz"
      sha256 "9752e9253046943d4bcc758bc4d1c1795d30b0182f177610f8ce0d8f7b669f2b"
    end

    on_arm do
      url "https://github.com/codedaptive/ting/releases/download/v#{version}/ccting-v#{version}-linux-arm64.tar.gz"
      sha256 "db4cf950c16f1966f771a2610c8cfb495d8de86c8594ee8541a1b89600b914e6"
    end
  end

  def install
    bin.install "ccting"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccting --version")
  end
end
