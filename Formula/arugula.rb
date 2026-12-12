# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.315"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.315/arugula-0.70.315-x86_64-apple-darwin.tar.gz"
      sha256 "09e72c9e3a06c7fa9052f3ee833243d9ed401a96d9f7f7ccc068cdf7cdd3c9cd"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.315/arugula-0.70.315-aarch64-apple-darwin.tar.gz"
      sha256 "073f61b9f00718def008b9420b58ce5c9fec597ea06b997efb36a33052b2a32a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.315/arugula-0.70.315-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b6ccf712d528316c04b14b2323c0eb2df97f338d464420763bf2b2934c6581e0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.315/arugula-0.70.315-aarch64-unknown-linux-musl.tar.gz"
      sha256 "329c0648e39eedbecc819f0f3f4184c8da59d2a4ba41b87ad42455415d04b7b7"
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
