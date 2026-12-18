# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.361"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.361/arugula-0.70.361-x86_64-apple-darwin.tar.gz"
      sha256 "0eb7f8128be4419f858c2bbbfbf4832ee0adf76ff312946ed8f9117505d2d396"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.361/arugula-0.70.361-aarch64-apple-darwin.tar.gz"
      sha256 "26072d5c312c9a994e0071e40c6ab426b4d01a769b6f143672dcea083226df3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.361/arugula-0.70.361-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d6351a9c2cef1a34444117fe16894f4adf76447a1680a03d11f9352e3077cfc"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.361/arugula-0.70.361-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b04cfe197278a002021fc20ffa22483fc653a6d411a66d036b454a1de075680"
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
