# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.341"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.341/arugula-0.70.341-x86_64-apple-darwin.tar.gz"
      sha256 "0489d1c169ea07f32ac8ab1a02b84662f8a5c7e373bdf057ff20259a2f880d60"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.341/arugula-0.70.341-aarch64-apple-darwin.tar.gz"
      sha256 "83134ae1c89a842a7940db2ee056aff2faa27ca0077031e5fb06560a2b918702"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.341/arugula-0.70.341-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae43d1ec8f09dc4fc13145372de11d362318954e3346458d857bbcae377bcce8"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.341/arugula-0.70.341-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30c733ad8ff8d575ef8f5769c2d97410b4477d6ed74f88abb94ba2ff78c7d834"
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
