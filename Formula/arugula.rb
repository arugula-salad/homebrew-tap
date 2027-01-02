# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.395"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.395/arugula-0.70.395-x86_64-apple-darwin.tar.gz"
      sha256 "4eb6f51a41186bde03fa43b18d25a0c699aaaf413f1913ff10406d997974bfae"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.395/arugula-0.70.395-aarch64-apple-darwin.tar.gz"
      sha256 "efd3f4b271589d4f7badedbf5e20f08bea0904af1ce0b40fa829b47451a8f310"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.395/arugula-0.70.395-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2e480169d5d69481169cae96df9880a37dab84b20c8b3b06b1c126a136b9c77"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.395/arugula-0.70.395-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c6a3d50057436d8b5a8d676aabade5b281ec9231b2531acb1ad26b5df4791386"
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
