# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.390"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.390/arugula-0.70.390-x86_64-apple-darwin.tar.gz"
      sha256 "416b111158e347f888c6dfc438b409fa34a0a82f6d83bbf12825daa5d0014a0e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.390/arugula-0.70.390-aarch64-apple-darwin.tar.gz"
      sha256 "01a1d51315d373f3b2f1d4f48e6fdb758123fabe845dfacf42510a115d0d3ca2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.390/arugula-0.70.390-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19d52885f0cf1a77bfb41ed5298bf5a6caf54bbadfa6432e4322af0a659d90c2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.390/arugula-0.70.390-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2917970bb63d81f179b4e89e1273e44cda6f6c73f09b67be192998940968b44"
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
