# Afaron for Mac: https://afaron.com (the app updates itself after this; Homebrew knows that).
# Written by scripts/publish-homebrew.mjs at each release. (Not named "afaron": a cask of the formula's name
# makes Homebrew on Linux refuse `brew upgrade afaron` and `brew uninstall afaron`, as it is from a tap of its own.)
cask "afaron-app" do
  version "0.1.19"
  sha256 "a9250637ab9776582a7cdee39ad5213c2b091581f8beac9b6561e52ecbb1c717"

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
