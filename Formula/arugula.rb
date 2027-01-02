# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.393"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.393/arugula-0.70.393-x86_64-apple-darwin.tar.gz"
      sha256 "ddad71496f379becfded094dcb035dd59f57ac5bc6bb2a8fb5138cbeb12ce63b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.393/arugula-0.70.393-aarch64-apple-darwin.tar.gz"
      sha256 "6ae312502bc7f35f8a1af22e7a15cbf7e05c4de1334890a145f1212b78a20e0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.393/arugula-0.70.393-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5168f0754e7b75a15614a1b515e351b8b3775b466f1a733ed1cdf073543a4fb3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.393/arugula-0.70.393-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35b84e19d97434449a341b54d7cda7a6e03ab63150b148b9f2c3a8dedc587f7f"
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
