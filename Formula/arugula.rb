# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.213"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.213/arugula-0.70.213-x86_64-apple-darwin.tar.gz"
      sha256 "9f7731b81abe87f6712e8aa2d43bda292a1fe5e03d9df85ef4b30ace620ab374"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.213/arugula-0.70.213-aarch64-apple-darwin.tar.gz"
      sha256 "4247f8fb2be87881f5bdcd1a3e4dac82705a3d444a75d6f10e9ad82bbba652d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.213/arugula-0.70.213-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d3a4eb1facf2a34988d7d725ec487aa6a657c4989bf91292a530c8d3b798cdf"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.213/arugula-0.70.213-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0f5b0edaa0fcfbd26c45d1ce37d616840a90c308603f1595d6ab51f2973a1eb1"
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
