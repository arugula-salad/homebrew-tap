# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.358"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.358/arugula-0.70.358-x86_64-apple-darwin.tar.gz"
      sha256 "249714cda7f5b046f29853ae80116479e344c87552220c144dbea1552e25b5e7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.358/arugula-0.70.358-aarch64-apple-darwin.tar.gz"
      sha256 "148407b7efb9aea5239ba5718748d40e7e8ab161bd827148a1b1d829b56a0a3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.358/arugula-0.70.358-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba6bbe3374bdbb74bdfaf6871f4de77bf0f4d9fbf50c46aedcf100905016ab5d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.358/arugula-0.70.358-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7dd1c8245fda7a9b1f6efbc073f7ddb04706e419c8e3ed01e39481094fdb5654"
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
