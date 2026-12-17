# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.346"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.346/arugula-0.70.346-x86_64-apple-darwin.tar.gz"
      sha256 "35df257a4038191ec4355709007652f1004e38f4cf0358c7792c80dd5ed209ab"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.346/arugula-0.70.346-aarch64-apple-darwin.tar.gz"
      sha256 "279482a10377c504908d702ce788005b273b705b37cfef0a8e22764479507d34"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.346/arugula-0.70.346-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be6b6ba5e5169b8eb267f5856a0a8b00364275fd658e0048e0a74497fce26f83"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.346/arugula-0.70.346-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b75bcdca843846131e7a69518d44c70359ec1763f9a66016faa1d1acb55009cb"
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
