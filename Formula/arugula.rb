# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.295"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.295/arugula-0.70.295-x86_64-apple-darwin.tar.gz"
      sha256 "33f087fa2a057d0973ba598edef67a13a05184cde4b69621fc8fd155a97f5a52"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.295/arugula-0.70.295-aarch64-apple-darwin.tar.gz"
      sha256 "962acfc6ccebf2050d7b118e6eb30d979202e9872190bbfbc9fda46fe5d77587"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.295/arugula-0.70.295-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6679b03de66e9b18b8d25179733631b13b75769254a9a31c570dcabb9f068306"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.295/arugula-0.70.295-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9d0520469c7b0ff43a1b1e2c601da04ba50bb512596b07247e5315ac5291152"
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
