# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.235"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.235/arugula-0.70.235-x86_64-apple-darwin.tar.gz"
      sha256 "d1c339767dae807b94bcd337b22860126d52da9633469c02b8a92f49c99a0180"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.235/arugula-0.70.235-aarch64-apple-darwin.tar.gz"
      sha256 "f6edadd2533dba5d5381c334d37454568b0262c3f0337a7ef9b288476a92c614"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.235/arugula-0.70.235-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b709c9da6f18fc00ebe9ceb0c85160066364c33556316e7f49933ed26c2b4b1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.235/arugula-0.70.235-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e480ba6d4efb71e4fffd45146a295fcffbcefb5baf66a3efbe545b1a8de951f5"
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
