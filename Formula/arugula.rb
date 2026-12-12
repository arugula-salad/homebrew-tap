# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.303"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.303/arugula-0.70.303-x86_64-apple-darwin.tar.gz"
      sha256 "241fe7625c17fa5c929a6296c003f2d9113f0dede130a5cbab5138f7555517f9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.303/arugula-0.70.303-aarch64-apple-darwin.tar.gz"
      sha256 "84e2a26f900398f30b39448afa9180f7b1d580372eb4127576078a7f8347f5da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.303/arugula-0.70.303-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac7977f44ed6d9ec88dd2c06652190b2c0fce0f00bf933aa7236078db07e400d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.303/arugula-0.70.303-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f682878858cbf777c28c40711b654601acabac66ba4d1e17db0f51a6b91419d"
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
