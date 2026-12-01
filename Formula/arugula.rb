# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.190"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.190/arugula-0.70.190-x86_64-apple-darwin.tar.gz"
      sha256 "99c6dac8fa2a2f41dfb7cbd73a644ab4fce9cf79f53077b10276ed137926570d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.190/arugula-0.70.190-aarch64-apple-darwin.tar.gz"
      sha256 "f67e4d2f22e3603f544e59530409d680b320308685e6b60e7cd155ef39e2d9ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.190/arugula-0.70.190-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d063248e03faefb0bfb87244f0e2b7aa47b01a486ab797c62631819e3c67e5e1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.190/arugula-0.70.190-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac939d2f364a720787902d41d9614790e759ae49754ee37079719e8e76e9d027"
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
