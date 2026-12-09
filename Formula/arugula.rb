# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.270"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.270/arugula-0.70.270-x86_64-apple-darwin.tar.gz"
      sha256 "0f4edc433f1a3d0e18c4cc763ae76b59b94963c6ddf56c5be2b080dc6a9be26c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.270/arugula-0.70.270-aarch64-apple-darwin.tar.gz"
      sha256 "b2b6630af56ce5f7b893d97bfb0e83ed0096bd82c87ece7c9e765e84698a821a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.270/arugula-0.70.270-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a64537bab1b58b796961216300a214dd606144a371c8b0f6f0119afcef97e13f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.270/arugula-0.70.270-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2680b35bdebecacd9bcf8aaafd15d0b2d51ec8b6e0171f6b4ee5d08e171de46e"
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
