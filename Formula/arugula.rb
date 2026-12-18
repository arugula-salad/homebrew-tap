# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.364"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.364/arugula-0.70.364-x86_64-apple-darwin.tar.gz"
      sha256 "f6ffa5fc3c422ada7c04a945be5ae4c7cfc6579852ddf0f1c26383055bdaec75"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.364/arugula-0.70.364-aarch64-apple-darwin.tar.gz"
      sha256 "99fd90029f3584ec031915cc42e7a20b4104ba5eeca8c2013dbd68723d7cb366"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.364/arugula-0.70.364-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54ce57764852c1406b6be78c2dd580c14f96f67f2a4d0b961b9bf17088e435c7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.364/arugula-0.70.364-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e6e527ea06d14f2aabbc5bd699daee28cdd7c6ef00ce606173e3bbf483d6ca6"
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
