# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.200"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.200/arugula-0.70.200-x86_64-apple-darwin.tar.gz"
      sha256 "be129330209008ff66582a22f1f63bc0244582bcbd69a612f5e51f026a15b05b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.200/arugula-0.70.200-aarch64-apple-darwin.tar.gz"
      sha256 "b459ad6672660555a62814628b4df0fa55973ed7fa4d064f4f7f0b6cfe973e7e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.200/arugula-0.70.200-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a98dddf4cc81d7e2fa7d3ed5d2ebd36354a0c355df0e97ff95f2b839565e8759"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.200/arugula-0.70.200-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f91529a8fffabdcc8d815eb1d17258e4f3a98237bc821da19ac7d4673d1d2b33"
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
