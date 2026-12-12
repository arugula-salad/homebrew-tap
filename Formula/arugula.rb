# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.311"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.311/arugula-0.70.311-x86_64-apple-darwin.tar.gz"
      sha256 "0d3743eece16d964260afd32dac571d837d937f470c0d058003ac2d516045422"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.311/arugula-0.70.311-aarch64-apple-darwin.tar.gz"
      sha256 "7037da22365eb53d94003580e0054ffc91247da050c0c026df23ab6a77a13747"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.311/arugula-0.70.311-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a26388716f172c55c692d1f9a0d0136a16c1db4bedcdd43ea6a2630cf46c9a72"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.311/arugula-0.70.311-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2700c2f8cfcd68ba0e573a2687649cd983ced7f232f87d5e477b4d09da17b14e"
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
