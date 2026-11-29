# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.170"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.170/arugula-0.70.170-x86_64-apple-darwin.tar.gz"
      sha256 "0d93487a9a0b7bc27ee042f3e71419767433a36ab2a07bafcc3ecf9e9525f2b9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.170/arugula-0.70.170-aarch64-apple-darwin.tar.gz"
      sha256 "4d8fab7e378b78021ee5de3ec99dfdc2eac3bed855203cb2ed018c2d47579d6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.170/arugula-0.70.170-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ef79ac5f1f890662dd11fa1289febedf3ef53952a7cf11c8c141dcc9580d8c3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.170/arugula-0.70.170-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11de4b66d7131c9a888d949160a33519e69cceed9fab102fb2339b01da04f30f"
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
