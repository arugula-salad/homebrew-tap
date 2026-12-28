# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.378"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.378/arugula-0.70.378-x86_64-apple-darwin.tar.gz"
      sha256 "7cf5cd7717c39ba22d93db6a3f9d3625d108329f755d014a19be2d12055a1e55"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.378/arugula-0.70.378-aarch64-apple-darwin.tar.gz"
      sha256 "50e842bd8a81b34868d4811a409cc6ceecebb1b0c97bcd7e921f2ea106fb10cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.378/arugula-0.70.378-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d765ac4c991b6833232cf6f8bc7bfb2cb57179039a1aa52dd89ad78b2c39b79"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.378/arugula-0.70.378-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12c5839d8b2f50c98a5d89e26814cdaf9d345dc284f2c5c395fabb6a74a1d8ad"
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
