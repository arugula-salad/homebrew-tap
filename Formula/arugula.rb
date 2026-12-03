# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.222"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.222/arugula-0.70.222-x86_64-apple-darwin.tar.gz"
      sha256 "e4bd68f63645342077e8e19d0b9dc06b76c4f456129b6c250990d3e5cf7d3990"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.222/arugula-0.70.222-aarch64-apple-darwin.tar.gz"
      sha256 "2a11062eda9ddbc9c53b0287c31a61f83b494207f974ae2d620daf1120380ee0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.222/arugula-0.70.222-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd6f09c79e0d718fea2c55424e9209233d93ee1191437eb32f4eddd25d93e236"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.222/arugula-0.70.222-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d1fda4c39e3a867e4bc75fa2d90cc1ed2e6d338e05ccb358769fbc3b9b969f31"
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
