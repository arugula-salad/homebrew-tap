# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.194"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.194/arugula-0.70.194-x86_64-apple-darwin.tar.gz"
      sha256 "e60893449e3c518db41832d5c3d3499983ee256aeabf34ab627547e9e0148185"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.194/arugula-0.70.194-aarch64-apple-darwin.tar.gz"
      sha256 "f1fedf1d7e2b9f5c5bd6c3cfaeed5e1ec3b6331879848f8254fb2bfe41e8edb3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.194/arugula-0.70.194-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e39604d0d5ee811312ea91748d971af82caae4df9b4460dc3d1b1265e2d4cc60"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.194/arugula-0.70.194-aarch64-unknown-linux-musl.tar.gz"
      sha256 "666c8aec8229e29011d1897176c858cd693ce3ff4b6cb24a25faaa453c349234"
    end
  end

  def install
    bin.install "arugulad", "arugula"
  end

  def caveats
    <<~EOS
      Start the daemon as a service (a launchd agent on macOS, a systemd
      user unit on Linux), and again after each upgrade:
        arugulad install
      It copies itself to ~/.local/bin, runs from there, and prints the
      next steps: where to open it, its logs, your phone (Tailscale) and
      Arugula control. Then, for Claude Code:
        claude mcp add arugula -- arugula mcp
      Docs: https://arugula.io/#install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arugulad --version")
  end
end
