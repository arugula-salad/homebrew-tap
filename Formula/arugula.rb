# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.220"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.220/arugula-0.70.220-x86_64-apple-darwin.tar.gz"
      sha256 "d800662053a080830b1413edaa4a5d1144e3e19deba0a9a2022d4959c6f6de4a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.220/arugula-0.70.220-aarch64-apple-darwin.tar.gz"
      sha256 "0328372f4bb2c6b12bf5b280f0b235ea9ba8ed5f615a2b9b9c48586b779de5f1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.220/arugula-0.70.220-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d789acca3be1c9ddcc79ba8bf66f9615827eb00f121248ad2f1602b50d181e6d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.220/arugula-0.70.220-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3551b0651665d2e2b3be3dc36b42182f5d06d76b0dac9de6971f17b056f01d31"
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
