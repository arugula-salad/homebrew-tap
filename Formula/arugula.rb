# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.278"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.278/arugula-0.70.278-x86_64-apple-darwin.tar.gz"
      sha256 "b4c64dd8e9aeb749002dc78bbff13d52b5394125b34b2ed4d45219a36b5fc415"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.278/arugula-0.70.278-aarch64-apple-darwin.tar.gz"
      sha256 "53bc35a20d83089b307db2450bb9f65e6238f47a13da76e1bd88e01e0cb76fd9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.278/arugula-0.70.278-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b8a3e20c883e7efffdd20369223083634ced8c64139272c95ef9321a810ceea"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.278/arugula-0.70.278-aarch64-unknown-linux-musl.tar.gz"
      sha256 "642bf27fb1f3f9d52a35bbcdc6b3e7285c15f2eba09062cac7cfb3d83175072f"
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
