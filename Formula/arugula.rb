# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.272"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.272/arugula-0.70.272-x86_64-apple-darwin.tar.gz"
      sha256 "022b3d1e44d73e315b068c7d6adbd00a31d92f365f43d9da86ffff3e1dee88a0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.272/arugula-0.70.272-aarch64-apple-darwin.tar.gz"
      sha256 "7857617d2f7d63ec9d57a3cb048a228e49055038a6ce4307e2177e9b31a60be9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.272/arugula-0.70.272-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8cfa11b19e46005f7eb06e4b1be66f35116917090a361811358ae39b57f581e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.272/arugula-0.70.272-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e18baea56cb4cf9b08e9f0630adcd80afe67f6a7109a8a81c354d333241457a0"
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
