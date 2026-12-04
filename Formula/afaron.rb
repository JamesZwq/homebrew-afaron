# Afaron for Linux (and Windows with WSL): https://afaron.com
# Written by scripts/publish-homebrew.mjs at each release; the package's own SHA-256 for each processor.
class Afaron < Formula
  desc "Your phone and the Claude Code and Codex agents on your own computer"
  homepage "https://afaron.com"
  version "0.1.20"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.20-linux-x64.tar.gz"
      sha256 "a83fa004c0f7543946aecf7691f67380360dbfde1b22ba56d69347b88ad1dbf9"
    end
    on_arm do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.20-linux-arm64.tar.gz"
      sha256 "b63b0dea68b6f7542966d57b11bfb3bdb97f1f21e4e4a00a524a705bcfba1ae1"
    end
  end

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/afaron"
  end

  def caveats
    <<~TEXT
      Start Afaron, sign this computer in from your phone and pair the phone:
        afaron setup
      Then, in a project: afaron claude
      Updates come with: brew upgrade afaron  (then: afaron restart; running sessions are kept)
    TEXT
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/afaron --version").strip
  end
end
