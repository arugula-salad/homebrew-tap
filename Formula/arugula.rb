# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.306"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.306/arugula-0.70.306-x86_64-apple-darwin.tar.gz"
      sha256 "43206b1bf33643a8c1661ee7f664bfff68f8b53f84021cd73a74f7a815901452"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.306/arugula-0.70.306-aarch64-apple-darwin.tar.gz"
      sha256 "88393345de4d094f1bac10973104e726b56a72563d944e1777d76517f8ffd6a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.306/arugula-0.70.306-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0bbcd837a22beb25b30cb1b22a9e6b237aa5b6b1a3bf94f5eb3284c4aab322dc"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.306/arugula-0.70.306-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb75dd66469bf5822313bd30872a7ff80d504503f50db64c7966d1c097a269b2"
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
