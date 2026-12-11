# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.300"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.300/arugula-0.70.300-x86_64-apple-darwin.tar.gz"
      sha256 "295176f132471e1f62a76742d29b50bc1aab88b56c042c28f5c9240e36140465"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.300/arugula-0.70.300-aarch64-apple-darwin.tar.gz"
      sha256 "d00ae269dd374efc385f3246c5e655fee6e208db9cc70e06d07051567c6b82af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.300/arugula-0.70.300-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f64a0e3005e9a223e6abeee20be42b6ac7330c02875ca32bc4b5481579f2330"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.300/arugula-0.70.300-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d561b932c6e2bcd3efbef5d8343787193d0779f840aebc2da086724e0e047517"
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
