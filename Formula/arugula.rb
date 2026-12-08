# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.255"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.255/arugula-0.70.255-x86_64-apple-darwin.tar.gz"
      sha256 "3170510a317f7675a3759663603784e9bd4c6de56d1f2d55663ca64b9b3b5136"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.255/arugula-0.70.255-aarch64-apple-darwin.tar.gz"
      sha256 "3008beacea782eafc0cb7f10b6acbfb1a776646c744a8b38cbb7bf5541ea1d91"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.255/arugula-0.70.255-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9c8579ab652aafbad2bd072abee01c3739df052e212bcb48305a5f7d17c5fd4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.255/arugula-0.70.255-aarch64-unknown-linux-musl.tar.gz"
      sha256 "48c19737a1db08afd2ebeef8994925b17a33e57753bf2f0438147d2e7435ee2c"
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
