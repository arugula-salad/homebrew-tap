# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.231"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.231/arugula-0.70.231-x86_64-apple-darwin.tar.gz"
      sha256 "4cae6ad9da4de48553617bb6ce48a2f6bb3eee5f6c5c12cf6621f521c3db969e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.231/arugula-0.70.231-aarch64-apple-darwin.tar.gz"
      sha256 "8ea9dede211f9266e82a087f801116a0caee2a2007d14f2d2b13b78f21190dfa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.231/arugula-0.70.231-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ecc455b5cc3e552bf5d06a5f3e58c29f732c5be0477b9b9014d80d22345d339"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.231/arugula-0.70.231-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad97f3ab60b7f9de97852b6942ac64655a645cd1dc4f1f530e316247d47464d9"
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
