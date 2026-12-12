# Afaron for Linux (and Windows with WSL): https://afaron.com
# Written by scripts/publish-homebrew.mjs at each release; the package's own SHA-256 for each processor.
class Afaron < Formula
  desc "Your phone and the Claude Code and Codex agents on your own computer"
  homepage "https://afaron.com"
  version "0.1.22"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.22-linux-x64.tar.gz"
      sha256 "c6b79c242acf2f1289a3afa22b5a2ee83f857567a5c755bb6dcb02d98c74c664"
    end
    on_arm do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.22-linux-arm64.tar.gz"
      sha256 "c57ed05e6e020470636d5cd1eb209243a2dcd5c7211f9862dcb8ee48e10313fa"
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
