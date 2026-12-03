# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.219"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.219/arugula-0.70.219-x86_64-apple-darwin.tar.gz"
      sha256 "32bceb22ea808275285ade347bbf8cb7eb9ec013ae45f92c0e137fdb71be947e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.219/arugula-0.70.219-aarch64-apple-darwin.tar.gz"
      sha256 "c742069947b93424f934e0ea0b2de3a9a61e1b130afe5672428a9ae4fe82c123"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.219/arugula-0.70.219-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8576033bf7b4df7d0a7a94ad9525ffe27a0b392f31bf2be0307ace4f3598971b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.219/arugula-0.70.219-aarch64-unknown-linux-musl.tar.gz"
      sha256 "703c96086647a7fc06e30c002e82da4aae6b194e05813256f6848d1eca2787ef"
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
