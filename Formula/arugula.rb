# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.360"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.360/arugula-0.70.360-x86_64-apple-darwin.tar.gz"
      sha256 "e41a83bf3b814e82a2c7f3f7320d175fd8522becae7bb7c694968c6645a336c2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.360/arugula-0.70.360-aarch64-apple-darwin.tar.gz"
      sha256 "fbd15c25f494984d0160b5747e4be523b7b1aaeeeb67018e5f2895e3129a4699"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.360/arugula-0.70.360-x86_64-unknown-linux-musl.tar.gz"
      sha256 "12c8193788e2b5e1c2b2d911873466b9bbd53ec8608e3b32e4198ebbb41574e9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.360/arugula-0.70.360-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6abb3886d674cb7674d0c22334ed57892548cb27ea908c056148839390c05e8a"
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
