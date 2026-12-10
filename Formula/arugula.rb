# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.283"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.283/arugula-0.70.283-x86_64-apple-darwin.tar.gz"
      sha256 "c080d72b94f5b01b1db614128acc27fe1dcc38133cd58d9e5143a3a839a91d26"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.283/arugula-0.70.283-aarch64-apple-darwin.tar.gz"
      sha256 "6af6a957a7ad2b60608b2fee0a49fd9d5aeeb42726dbe688789b860e27841da8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.283/arugula-0.70.283-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54e955ea64ecfc4a847f170d8f2a0dca7eeef4641e2c7113c68687891294251a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.283/arugula-0.70.283-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f42f177a864df056ac204551a506e277b4344c6693bed7e81c85b66badc85fb4"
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
