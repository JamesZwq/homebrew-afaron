# Afaron for Linux (and Windows with WSL): https://afaron.com
# Written by scripts/publish-homebrew.mjs at each release; the package's own SHA-256 for each processor.
class Afaron < Formula
  desc "Your phone and the Claude Code and Codex agents on your own computer"
  homepage "https://afaron.com"
  version "0.1.19.1"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.19.1-linux-x64.tar.gz"
      sha256 "920286b0034298ed51ea6f1700fc52155dcbf5d9a93f39a4b22ac92bbaaa6d49"
    end
    on_arm do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.19.1-linux-arm64.tar.gz"
      sha256 "bfd5e67d78d5bbbb178bc195debd59d5f6b13b883a1d0f1cd7aef289a8c4128e"
    end
  end

  depends_on :linux
  depends_on "tmux"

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
