# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.331"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.331/arugula-0.70.331-x86_64-apple-darwin.tar.gz"
      sha256 "8945b6d5b6348595c61d63061e65833bd8bf788e33447b79084b82d3ca0170be"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.331/arugula-0.70.331-aarch64-apple-darwin.tar.gz"
      sha256 "350a837df562600c9fe3efa5d685ffbbcbdd8cf1cafb979b868312d632c17ce2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.331/arugula-0.70.331-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8949aa0e29ff22d17169eb4a7c265d78ed8809056d34c08558ac04646c579fac"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.331/arugula-0.70.331-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f4632656dcb0cda10d223e7a017a0687b3b50568e1d37f7db02edd80c14a95e"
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
