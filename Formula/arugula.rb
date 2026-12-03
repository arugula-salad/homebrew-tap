# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.215"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.215/arugula-0.70.215-x86_64-apple-darwin.tar.gz"
      sha256 "73e728fd17dc4799843633af9d09ffbf913aab5966c21295d52a8ff669548109"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.215/arugula-0.70.215-aarch64-apple-darwin.tar.gz"
      sha256 "6fa8904201359fa61385b95ce87f4c8eaaabe5c78dcd6299df0b7b34c63a7c5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.215/arugula-0.70.215-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f74796ba7a0a74a4af904d704cddc2b91b67d2161f18a455887ae0d5db56555"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.215/arugula-0.70.215-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f4feca95212012610901c4d87a3d740c07fb1cd7cc4542b8bc0f6e9a1244ca0"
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
