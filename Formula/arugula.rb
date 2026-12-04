# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.227"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.227/arugula-0.70.227-x86_64-apple-darwin.tar.gz"
      sha256 "eba8ac555c78d1e70f2bf62f63d6d615ef8131162d77c5e770bbd30dfc81262f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.227/arugula-0.70.227-aarch64-apple-darwin.tar.gz"
      sha256 "477a95631ce593f452dd0477f59ca82817c1d08a1a80f3de1846e69739e5a72c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.227/arugula-0.70.227-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bfdcdc38188b4f8ce319411a7e98f0b46eff243613edd5729830e967153454da"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.227/arugula-0.70.227-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a7b98d9b0223d87533f0e921c2ee0c75a51cea540374de7c31d7f08b4944d33d"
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
