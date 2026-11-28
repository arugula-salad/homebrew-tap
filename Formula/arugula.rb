# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.164"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.164/arugula-0.70.164-x86_64-apple-darwin.tar.gz"
      sha256 "0e198177d789c79180cae0d3bec8d324f8ec68de2d9fc820f8a73262055923b1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.164/arugula-0.70.164-aarch64-apple-darwin.tar.gz"
      sha256 "c57af6c99658a3475af289e42ba79e67737a0bdeb0352efd20234ed56ac623d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.164/arugula-0.70.164-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08ea579248862397fe222b13834c1f87c4c8778b2ead2be2a62941b06691cdf3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.164/arugula-0.70.164-aarch64-unknown-linux-musl.tar.gz"
      sha256 "722ccac472709c1132643fdbc9e5fad0905276722b4ad4973572adb4b8aca51b"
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
