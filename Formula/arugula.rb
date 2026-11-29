# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.172"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.172/arugula-0.70.172-x86_64-apple-darwin.tar.gz"
      sha256 "67331d43a71195139df896aec37fd1655480ac0f3c279148c01b6a55ec0665c2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.172/arugula-0.70.172-aarch64-apple-darwin.tar.gz"
      sha256 "4f4c5baa00538a13e6489494dc1958c564dae5d80d29df5cba26832c8de8e6d5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.172/arugula-0.70.172-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e80b07a71db9a7cd0c131323025b14dc2ef88e6df0d4ca792f3eccc0227033a0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.172/arugula-0.70.172-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49e6892a4105da53304d25d94eb240da42af14f1562f6b1ce59e4e60d7547183"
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
