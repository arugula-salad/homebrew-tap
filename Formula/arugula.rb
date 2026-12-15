# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.327"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.327/arugula-0.70.327-x86_64-apple-darwin.tar.gz"
      sha256 "f99207b164a9e62d6df281d34dd6f80298837fc4dbba060409fb7e557682e7a1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.327/arugula-0.70.327-aarch64-apple-darwin.tar.gz"
      sha256 "4b96e3f8e7d609869b51fa820f30b793bb9c7f732564d06efba47edb671b8edb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.327/arugula-0.70.327-x86_64-unknown-linux-musl.tar.gz"
      sha256 "46a8a0b9d536844d8b3c8f2f1f609eed30431fce4f90df714fb56c097676a773"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.327/arugula-0.70.327-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10b5ad95e3e322cc40c524abb1604dd7b80ae72cc4cb2590efe7880006ecdd26"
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
