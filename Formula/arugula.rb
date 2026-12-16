# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.336"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.336/arugula-0.70.336-x86_64-apple-darwin.tar.gz"
      sha256 "9296ab3059e06ad6d8711a4318f5c4885d9dbe6b3faf60268d89009a696c5a66"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.336/arugula-0.70.336-aarch64-apple-darwin.tar.gz"
      sha256 "137e595738f643e1d6c85b4bc879aaa706218f4f90d262475f6b6053841e04b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.336/arugula-0.70.336-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5ed078e5b5c58e414ef6637772ff5a5f48c4891c712a437063a3b00a61d8d4b0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.336/arugula-0.70.336-aarch64-unknown-linux-musl.tar.gz"
      sha256 "774d1f7614b8c5329e04c41692e29379548047d86220dc7c53cafd1a7d309144"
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
