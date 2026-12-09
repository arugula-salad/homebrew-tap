# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.271"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.271/arugula-0.70.271-x86_64-apple-darwin.tar.gz"
      sha256 "79d49379797e55f15115bae7570d24336c817efe803f1c63ff65c5a2c0ccdca6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.271/arugula-0.70.271-aarch64-apple-darwin.tar.gz"
      sha256 "26b7dfc0e0e8114f16aca97c4d967d80705d9242ef10a4467a08af9d2a66c001"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.271/arugula-0.70.271-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a87bd20e0fbca5f43f54c0e14b1f72115338f767ea814086c93ee28f766ac70"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.271/arugula-0.70.271-aarch64-unknown-linux-musl.tar.gz"
      sha256 "781954db00a1f7310e764059ea2b0de22027a322a647315f743247b655a35e6f"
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
