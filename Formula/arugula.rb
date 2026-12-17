# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.355"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.355/arugula-0.70.355-x86_64-apple-darwin.tar.gz"
      sha256 "286ad9a35fdf82e340913503f74f7d51565920d9f12beb934d76c00737b1c836"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.355/arugula-0.70.355-aarch64-apple-darwin.tar.gz"
      sha256 "c2cf234d869735c10221e097d344fc69e83ba485d688820af68b37eb0ccdd4de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.355/arugula-0.70.355-x86_64-unknown-linux-musl.tar.gz"
      sha256 "597a7bb967d89b691d25e5576c4c7f281539edd14ec6f63ae92072022d8a0c82"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.355/arugula-0.70.355-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8f52ff6bf78f942528f6a4ef03b7a4fa14b73ec0b102692e7f7558ea78aaac4"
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
