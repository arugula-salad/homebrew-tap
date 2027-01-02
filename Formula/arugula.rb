# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.391"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.391/arugula-0.70.391-x86_64-apple-darwin.tar.gz"
      sha256 "789f0f1e81008a496ff2c02350c9ab5f3fe840ffcfbf643aed60d8e4b3a2d90c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.391/arugula-0.70.391-aarch64-apple-darwin.tar.gz"
      sha256 "a864f7cbdcf2327b3cb729f889954bee092bba91579e855e9f42b8ded25f29c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.391/arugula-0.70.391-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3aab81893d0a862cd717b8d403025715f190fcc6b0b017907451b880640fb1d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.391/arugula-0.70.391-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2d735744d577ca40abc56769c1b66228a59d3db48d01f11d49a3cc7a7446369"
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
