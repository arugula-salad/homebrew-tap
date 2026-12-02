# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.202"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.202/arugula-0.70.202-x86_64-apple-darwin.tar.gz"
      sha256 "e564081ab3be5f99ef8570ee29b12eb6c5a9492c0203921b6c04d37e8f3c579b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.202/arugula-0.70.202-aarch64-apple-darwin.tar.gz"
      sha256 "e7597ef7e22f6b0f05dd8d9f41b3802d65b814a78801a0536323bfc3bea7e703"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.202/arugula-0.70.202-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c51a0af89c17268a2bb78c60912308154d2f2036309e65fa72013f38692c5653"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.202/arugula-0.70.202-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bb025efff6fd445c003611cfe14b097892fa8a33defd5977d4ddfd626abfc327"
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
