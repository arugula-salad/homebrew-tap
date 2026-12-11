# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.296"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.296/arugula-0.70.296-x86_64-apple-darwin.tar.gz"
      sha256 "52b8e6ca1d54abbe0080dabe835a6f36bc9ac126848dfc28eac86ee4a5ac91ca"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.296/arugula-0.70.296-aarch64-apple-darwin.tar.gz"
      sha256 "42210f0703ee5046c32e8cba4e69b94f8678f1b3fec1f60f1672679cb903ae1f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.296/arugula-0.70.296-x86_64-unknown-linux-musl.tar.gz"
      sha256 "58df23f0f995cfbfecdd6fb0a7f881fb3b5c292fb4846b80ad8a0f5daced9f3f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.296/arugula-0.70.296-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a1a39de6996919812c990ec85207f8e689d06a1bcc24056641c79daf1855282f"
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
