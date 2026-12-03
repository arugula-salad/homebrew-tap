# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.212"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.212/arugula-0.70.212-x86_64-apple-darwin.tar.gz"
      sha256 "fdb223776ccf72fc0211918a6f9c5a3af528c2b01d4481147bd80051fb0cd335"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.212/arugula-0.70.212-aarch64-apple-darwin.tar.gz"
      sha256 "15145da7f8fdc9d537f17d5f6d2ef8b95f170103aeac05bec4605ac553fe90e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.212/arugula-0.70.212-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2dd675b41c71fdd65ee65f6a975cc964d1337b072d0ef43a06ea75fa3203f1a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.212/arugula-0.70.212-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4020149b6ecaab73dd797a943dd74c62d7e92f8d1771acb9182ceea7bbe7ab3a"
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
