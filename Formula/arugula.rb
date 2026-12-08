# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.257"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.257/arugula-0.70.257-x86_64-apple-darwin.tar.gz"
      sha256 "0f64f9504ece3c911c44d8e9baa9564929446e0aa95ed3732d61318f38c40e64"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.257/arugula-0.70.257-aarch64-apple-darwin.tar.gz"
      sha256 "51d9d2013cd9a62f201853402933fc9b7c311d61c0b9ca075ce118fcb36e0e7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.257/arugula-0.70.257-x86_64-unknown-linux-musl.tar.gz"
      sha256 "550886acb789949d33b28efdaef195d8acaaafb7ca7d3cb90ce4c87fd6556f57"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.257/arugula-0.70.257-aarch64-unknown-linux-musl.tar.gz"
      sha256 "240a41dc3da0ebb1c609fd1cb76e42599ffb5b31b2e71b01367761d663b565e9"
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
