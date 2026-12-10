# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.277"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.277/arugula-0.70.277-x86_64-apple-darwin.tar.gz"
      sha256 "9405405bb25f7301e0b883ef7e63a5ff809a99dc832dc41563389658f2300b79"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.277/arugula-0.70.277-aarch64-apple-darwin.tar.gz"
      sha256 "a17870e486f1f570ac8c7945adc849b5364225fadb461a09996e72d3ea8cfb83"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.277/arugula-0.70.277-x86_64-unknown-linux-musl.tar.gz"
      sha256 "93fab185954d82042e800f26c0ffa4eef1a27ab0ef96c4d2705a1db8eacba936"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.277/arugula-0.70.277-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de11e3ed3d6a49f129758c3d51f91b5f749c010f3c5ca299daffe9bf7ab2a8c6"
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
