# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.384"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.384/arugula-0.70.384-x86_64-apple-darwin.tar.gz"
      sha256 "b9c7f51fbdf346d7e77c4f72116bc77f83dc1c118c8ec50bd3f0be8209d52404"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.384/arugula-0.70.384-aarch64-apple-darwin.tar.gz"
      sha256 "16088512c93f37f7fb467f9e9081362348a3f7a4b597c1c7c617101dd489ad5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.384/arugula-0.70.384-x86_64-unknown-linux-musl.tar.gz"
      sha256 "285529e37b9422d6145e67827a77ba8731416e8438a3f929c22e2a28b774ab4d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.384/arugula-0.70.384-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a309fb679e62865b58234b79146d90293673a2391ffabaf5ecfab7583e527d07"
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
