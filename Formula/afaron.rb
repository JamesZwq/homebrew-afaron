# Afaron for Linux (and Windows with WSL): https://afaron.com
# Written by scripts/publish-homebrew.mjs at each release; the package's own SHA-256 for each processor.
class Afaron < Formula
  desc "Your phone and the Claude Code and Codex agents on your own computer"
  homepage "https://afaron.com"
  version "0.1.19"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.19-linux-x64.tar.gz"
      sha256 "13a267bf32f3d6e97972a2125a65acc8f403c284db7250b2992700623750ebc3"
    end
    on_arm do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.19-linux-arm64.tar.gz"
      sha256 "69a270d722070ff1b58d527eacee5bdc989fbfb84e58ad35f3f5326a8c7dcd45"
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
