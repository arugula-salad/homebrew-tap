# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.369"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.369/arugula-0.70.369-x86_64-apple-darwin.tar.gz"
      sha256 "fb2b4763ce3eb1d013e59705dd081afb28d66c9069105c5f69d8504132829870"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.369/arugula-0.70.369-aarch64-apple-darwin.tar.gz"
      sha256 "31a1a097e39541c7388b2fa8ea679221504767110400bdda454d857bcd356ac8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.369/arugula-0.70.369-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c69a3247e71c5a99d171e86e1503d2279d8a1e1c41255ddde9fdd778de7a63ec"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.369/arugula-0.70.369-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d40da13585eb5378d58980749a31b1e945a71b077ff0e8b2ac1a20bba4e1df22"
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
