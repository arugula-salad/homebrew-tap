# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.193"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.193/arugula-0.70.193-x86_64-apple-darwin.tar.gz"
      sha256 "fba01b12e1ba479e3bf75dd35acbee3c7696b089a7ffad8a834301896bba8fbd"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.193/arugula-0.70.193-aarch64-apple-darwin.tar.gz"
      sha256 "b93cbb5cfb49ecb798d0a3e26571cbbdce5e5b41256c84eaa13a04671cb2fad4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.193/arugula-0.70.193-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aed9ac1a4d7dd2aef8651d02bb427dd785c7c1e71b11bde35ae3e4dcc71f7eb2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.193/arugula-0.70.193-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe975f61797500a5061f09843e1c949e32a12cdb97cbedae3e4263cba38d9ab0"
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
