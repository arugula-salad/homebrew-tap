# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.365"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.365/arugula-0.70.365-x86_64-apple-darwin.tar.gz"
      sha256 "e44b083a086a8e1f1bfb0b754b163f3edbbcde121edd211a9cc2dff0a4fdd3ec"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.365/arugula-0.70.365-aarch64-apple-darwin.tar.gz"
      sha256 "9421ae5b441a21dc35a0c61f33caa56361fb4a31732a168d99281ae453fd38fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.365/arugula-0.70.365-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f78c1a26c1072674695d97f040c8df0c2f2a4c59ac7d57a08e3ad10bf1684e31"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.365/arugula-0.70.365-aarch64-unknown-linux-musl.tar.gz"
      sha256 "688f6f452f360f9befc872b3c16c589a7ac6e607e585121e455101057bf0a708"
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
