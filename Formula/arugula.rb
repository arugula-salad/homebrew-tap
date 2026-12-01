# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.191"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.191/arugula-0.70.191-x86_64-apple-darwin.tar.gz"
      sha256 "d7dd382e35b57222b1f4075a8489557bffa66f0f5635e82df9c086dbd647d149"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.191/arugula-0.70.191-aarch64-apple-darwin.tar.gz"
      sha256 "86fc66541ca8bd49586f3be3374ccaf72a0ac6c5a31634efaefbd42ef8315c97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.191/arugula-0.70.191-x86_64-unknown-linux-musl.tar.gz"
      sha256 "192a259122b240a73f29ea58ed1964240ca56fdce90b270e873dee06f59de2a9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.191/arugula-0.70.191-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30d4290431e89e7a0686482a1b3ec71c388aa32ede12aab01a108755df7197d6"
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
