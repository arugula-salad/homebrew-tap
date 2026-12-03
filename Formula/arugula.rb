# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.223"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.223/arugula-0.70.223-x86_64-apple-darwin.tar.gz"
      sha256 "68a77754b1baaa972bcaeca1b842b696309838fcab17c33b01afe9490bc398f0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.223/arugula-0.70.223-aarch64-apple-darwin.tar.gz"
      sha256 "2022a4a98b67f918e5f56cd0780992333fd37114fe2da50b08f2b337a950d609"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.223/arugula-0.70.223-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d5820edabf0109b319d798d60597cd37387c0812c5f6ccfdc373302a0dcebb70"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.223/arugula-0.70.223-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24a7b913babea0327c829bca53bf975abfa635817da0f8a7d8fae77e4c3fabb6"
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
