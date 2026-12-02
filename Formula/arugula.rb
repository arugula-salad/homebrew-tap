# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.204"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.204/arugula-0.70.204-x86_64-apple-darwin.tar.gz"
      sha256 "cfa2c53f3899d8056f4fc0590450bc76a990ee244981192e633aa54c8b960ece"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.204/arugula-0.70.204-aarch64-apple-darwin.tar.gz"
      sha256 "48cd62d1453f4073fb953c2af928777af64e5e2d5529192abb3f877ae18086dc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.204/arugula-0.70.204-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1e34239dd94668a63aeb77d8710aebd30b1f85febedeab459f6885941f2b819"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.204/arugula-0.70.204-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bbe163f0085934db2e922bf73a7fe8a8e0499b74a19b07721b1c56890bf79bc4"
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
