# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.165"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.165/arugula-0.70.165-x86_64-apple-darwin.tar.gz"
      sha256 "654ab4ffa48c021cdf995271a738a15743a9c207cc11f7fdc3cfd28132a25f92"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.165/arugula-0.70.165-aarch64-apple-darwin.tar.gz"
      sha256 "cd8321585ebf8bff308e2e02ec296b189d339fb90b6beb5fcdb84b9927585fec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.165/arugula-0.70.165-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c62ed25b011b7539009707957a6329d94f69a71883906036d5319b9cdc3b409"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.165/arugula-0.70.165-aarch64-unknown-linux-musl.tar.gz"
      sha256 "39ade586f806cf665a12f51c50b09837db1cdab65f856833241fc140d543c525"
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
