# Afaron for Linux (and Windows with WSL): https://afaron.com
# Written by scripts/publish-homebrew.mjs at each release; the package's own SHA-256 for each processor.
class Afaron < Formula
  desc "Your phone and the Claude Code and Codex agents on your own computer"
  homepage "https://afaron.com"
  version "0.1.19.2"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.19.2-linux-x64.tar.gz"
      sha256 "7b73fb485a962f42f65b41b0f57de7af4a05fc8424e451a89ab6d37398e2ef16"
    end
    on_arm do
      url "https://relay.wenqian.dev/v1/release/afaron-0.1.19.2-linux-arm64.tar.gz"
      sha256 "0165b110a5b8fc661650031ecc60c91881577b0d139b587a7cbe8ad400b3c9f7"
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
