# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.242"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.242/arugula-0.70.242-x86_64-apple-darwin.tar.gz"
      sha256 "9981a4179867ce2474624b6b8eaf83fe0e7fb1ac4481fbbff086e4a5da71a56d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.242/arugula-0.70.242-aarch64-apple-darwin.tar.gz"
      sha256 "2c50efd76f7711dfc09cd8aebace597ec4b10b8397aca2a427b0a29aec757c5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.242/arugula-0.70.242-x86_64-unknown-linux-musl.tar.gz"
      sha256 "97ea8e4d5b60e8872ecb6b47efc4446514c4ea2bb1b8fb71ab1a468755770c61"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.242/arugula-0.70.242-aarch64-unknown-linux-musl.tar.gz"
      sha256 "17f7b57427c1c672361dc41e5fd3e079bacce86dd53ce4f070b2be6eca65a38b"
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
