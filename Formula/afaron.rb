# Afaron for Linux (and Windows with WSL): https://afaron.com
# Written by scripts/publish-homebrew.mjs at each release; the package's own SHA-256 for each processor.
class Afaron < Formula
  desc "Your phone and the Claude Code and Codex agents on your own computer"
  homepage "https://afaron.com"
  version "0.1.21"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.21-linux-x64.tar.gz"
      sha256 "17ac3726b6780578346392808530fc6849edada4d8eb543f20dd13c8d303e62f"
    end
    on_arm do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.21-linux-arm64.tar.gz"
      sha256 "3f22c489a6ed25f73dc5192b1b19f9b58485aa6d637f7d49d0609f2bdc4cf49b"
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
