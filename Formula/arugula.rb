# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.195"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.195/arugula-0.70.195-x86_64-apple-darwin.tar.gz"
      sha256 "efb770c3ce90c549284b28ceb96389a6c4b1a27287251ca779c7d0c923374e41"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.195/arugula-0.70.195-aarch64-apple-darwin.tar.gz"
      sha256 "5bf9005bd0810d617631413a2aac3bbdbf76b9bb3083e7cbed3b5e8d25f413f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.195/arugula-0.70.195-x86_64-unknown-linux-musl.tar.gz"
      sha256 "950510c679aa256ef583cc65e340ff046ba0304a092496d0222107f9a4fc3284"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.195/arugula-0.70.195-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6fde53161dd5e43e7ecf88a1845fcf23827ada0248301a7a69332b04c270f57"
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
