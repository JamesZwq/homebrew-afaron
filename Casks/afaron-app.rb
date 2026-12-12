# Afaron for Mac: https://afaron.com (the app updates itself after this; Homebrew knows that).
# Written by scripts/publish-homebrew.mjs at each release. (Not named "afaron": a cask of the formula's name
# makes Homebrew on Linux refuse `brew upgrade afaron` and `brew uninstall afaron`, as it is from a tap of its own.)
cask "afaron-app" do
  version "0.1.22"
  sha256 "ae56f34f07960156e072224f1e0626b51537d377ea6140fe8a09f79d5bf6bef5"

  url "https://relay.wenqian.dev/v1/release/webssh-#{version}.dmg"
  name "Afaron"
  desc "Your phone and the Claude Code and Codex agents on your Mac"
  homepage "https://afaron.com"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "webssh.app"

  caveats <<~TEXT
    The first time you open Afaron, macOS stops it (beta builds are not notarized by Apple yet):
    System Settings > Privacy & Security > Open Anyway, once.
  TEXT
end
