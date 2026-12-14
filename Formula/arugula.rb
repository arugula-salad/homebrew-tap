# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.323"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.323/arugula-0.70.323-x86_64-apple-darwin.tar.gz"
      sha256 "2523145fb65cef38c2defbb3ee33e1409a4fba94e19a47ebd15dc77bda3542c9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.323/arugula-0.70.323-aarch64-apple-darwin.tar.gz"
      sha256 "1e78b6ec86fb2d665b76fbcbac1d71646af3d67a8cd0f0ae13a0419ab83fd25d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.323/arugula-0.70.323-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e9f4f4d13f3d06d6bdb0f1cfdeeba709de14fdfeea19aef2a7a096c8bed2c0d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.323/arugula-0.70.323-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9ae27cae5336f457af53fb2689c2fcc307407303f5d2a126600ec9472a700b8"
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
