# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.322"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.322/arugula-0.70.322-x86_64-apple-darwin.tar.gz"
      sha256 "878d04930b177e00753e35135b119ff77f29340980b7d51f19a25e054ad02adb"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.322/arugula-0.70.322-aarch64-apple-darwin.tar.gz"
      sha256 "8b22fc5b26fb162e8f9171c155f387bc46e9a98eb4e27a6eee5b50597f2ff9ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.322/arugula-0.70.322-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9142221dfa27d9221fdfc392919632f6b853d186c8c224505f75f795dc2a4f1b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.322/arugula-0.70.322-aarch64-unknown-linux-musl.tar.gz"
      sha256 "027a80a920df9a24c89223c1c953c01530d36e6224ad1513f73e53908996c728"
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
