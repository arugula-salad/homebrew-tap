# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.263"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.263/arugula-0.70.263-x86_64-apple-darwin.tar.gz"
      sha256 "b789785bea8a54a3e22adebe1869878bc88ce75db3dbbfcb7dba55912ab35c45"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.263/arugula-0.70.263-aarch64-apple-darwin.tar.gz"
      sha256 "05b2ca5e05b697ca065114cd31db7e8183b76199ae828f7c5b23ba46e26c6579"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.263/arugula-0.70.263-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd77759268a25f48691ffafaf192aade292097406eb169568cb0406688739504"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.263/arugula-0.70.263-aarch64-unknown-linux-musl.tar.gz"
      sha256 "894b4896fed0c4970a8849d166d2e985ebb6363a65bbdabddb613bfbe8f72078"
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
