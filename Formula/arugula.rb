# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.250"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.250/arugula-0.70.250-x86_64-apple-darwin.tar.gz"
      sha256 "5b3c5be03e5b9321cfd121bc9595ed950d3d2155f4c69217d97c807725b6d754"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.250/arugula-0.70.250-aarch64-apple-darwin.tar.gz"
      sha256 "7f224c8b1ea1b16d99f88e84c846fa3a9c8618a235392f57dc03b270b141a3df"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.250/arugula-0.70.250-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b8721106cb5a97a3d1274bcb5ef75eee442fb46fe97cc595b82a763f12c9a37"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.250/arugula-0.70.250-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c537a5a0d7b86d512c5d6517371b31b4d4cf61dc284b22074c805314174ceee2"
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
