# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.389"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.389/arugula-0.70.389-x86_64-apple-darwin.tar.gz"
      sha256 "9711f35e3298de7afd5e86e527ea1da254724d99e603f25b6943e2bc881b7899"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.389/arugula-0.70.389-aarch64-apple-darwin.tar.gz"
      sha256 "e4c8ca9bf11fffa7d47168c5ebb8523a698766132831444db34492da6690d70b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.389/arugula-0.70.389-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c86eae58961c67feb81828accd16ab0de7672f47c141473e731d508db4b40b35"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.389/arugula-0.70.389-aarch64-unknown-linux-musl.tar.gz"
      sha256 "69006185b837d1b2f2fd647b2be7f73aa087a61e8870c7105622f9578dd02c58"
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
