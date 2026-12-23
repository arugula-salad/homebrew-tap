# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.375"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.375/arugula-0.70.375-x86_64-apple-darwin.tar.gz"
      sha256 "7e2b5ba34ad56b609e73478c0f120604b6756101c17b98243b67e655797ac97f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.375/arugula-0.70.375-aarch64-apple-darwin.tar.gz"
      sha256 "1da32128e6e4f01e898eaed81fc1dcd26c119b4d19f53f582ab1cde5fc028e6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.375/arugula-0.70.375-x86_64-unknown-linux-musl.tar.gz"
      sha256 "400248343487dad35da446d0bba3287cfc658470e44b161859beb43650a8a368"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.375/arugula-0.70.375-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0f56da287d98f28802fc3ebfea7f698ae48a4a29b3960268a679aec9d59307dc"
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
