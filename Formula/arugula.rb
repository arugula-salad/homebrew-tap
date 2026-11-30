# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.185"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.185/arugula-0.70.185-x86_64-apple-darwin.tar.gz"
      sha256 "e55a74c9794996b0e90f8793252dbb699d1308961849da317c80d41aaa11bb6e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.185/arugula-0.70.185-aarch64-apple-darwin.tar.gz"
      sha256 "ce139f7c0bd880ec95543b2c59418a8938745fc598e87600d0a6be24250e8cd3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.185/arugula-0.70.185-x86_64-unknown-linux-musl.tar.gz"
      sha256 "95c28158ce92605e1b1b9f2614b899112bd757a3cd393138d50f3135b8d55baf"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.185/arugula-0.70.185-aarch64-unknown-linux-musl.tar.gz"
      sha256 "142418faa066844437ae7a8dac56a7e29a5a0dc17d6ee6d07f0a439859f02765"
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
