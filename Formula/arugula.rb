# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.254"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.254/arugula-0.70.254-x86_64-apple-darwin.tar.gz"
      sha256 "46b9d82263ebebd2dfdb7297b06d6bf6c4258a6b055266f28b2e6cb7447be989"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.254/arugula-0.70.254-aarch64-apple-darwin.tar.gz"
      sha256 "086807f830c8b9b04c3c10e347475fef43bf7623f134fac3ab397d6860123abd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.254/arugula-0.70.254-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9fc1c59bf89e882a82a3696ef674c3e93ab341dc0a2de8fef392d373a3c07454"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.254/arugula-0.70.254-aarch64-unknown-linux-musl.tar.gz"
      sha256 "942e4d0bef2e2b96a51a6ac931836abdc39fbf992ec11102ee6dda30f7ca27dc"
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
