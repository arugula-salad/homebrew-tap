# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.268"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.268/arugula-0.70.268-x86_64-apple-darwin.tar.gz"
      sha256 "b576504e3f35f9fcb5d68e764eb0d29aa82e3b2fe63dbb295d0fe1b19699df9e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.268/arugula-0.70.268-aarch64-apple-darwin.tar.gz"
      sha256 "eb2a895046beaa3f165d24a81944ad60ab7e303f312062491bf1949ca24356ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.268/arugula-0.70.268-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d3e3704b18fba624d565bb17876980c4e61ad8e5b839a61c5f9da76dc00bf38e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.268/arugula-0.70.268-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1457a6f75ddb9472883654e8edacd4d9b06d0c9e325aa5a368541800c479853a"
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
