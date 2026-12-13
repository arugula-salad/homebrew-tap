# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.319"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.319/arugula-0.70.319-x86_64-apple-darwin.tar.gz"
      sha256 "58396837bf89a168b2a7bb99ae7c950a54123d10ab560c2065557a8547369573"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.319/arugula-0.70.319-aarch64-apple-darwin.tar.gz"
      sha256 "11315bf66e576c7c4baca1d80aedcc5a9b368ec64e47cfe02aa9f16ee10c15ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.319/arugula-0.70.319-x86_64-unknown-linux-musl.tar.gz"
      sha256 "005f2b34d952358384a81dbf7ad23c348a94f1a953ade829be22fefc369d9440"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.319/arugula-0.70.319-aarch64-unknown-linux-musl.tar.gz"
      sha256 "655cf8254e935b034d88d509e1410971fc5db2b69f1f54c6da43e8fbd10e92bf"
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
