# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.301"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.301/arugula-0.70.301-x86_64-apple-darwin.tar.gz"
      sha256 "1b2d08124c22fc1d2af06da1dca9629e476610d3e2f02806a646520f7c5609e5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.301/arugula-0.70.301-aarch64-apple-darwin.tar.gz"
      sha256 "17044ce604105c1928a8ee4d5fccebf01443c8724fe119017e3fde1231a75840"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.301/arugula-0.70.301-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f75bf193b55c6b307117b209601a2192fc2306eee986fa63584115c6341f6a6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.301/arugula-0.70.301-aarch64-unknown-linux-musl.tar.gz"
      sha256 "acc042684ceb1131576829b9f2905ccbb822d78a032c22e402b3c2caa28c8843"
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
