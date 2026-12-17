# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.357"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.357/arugula-0.70.357-x86_64-apple-darwin.tar.gz"
      sha256 "02897b979ca7f07275ebf83f85a6a338e796b148f5614b4996a85266cb829de3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.357/arugula-0.70.357-aarch64-apple-darwin.tar.gz"
      sha256 "847b4551ed6af6085b230f447bb583cfd2566b1044f4c30e1a95340c7ae77206"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.357/arugula-0.70.357-x86_64-unknown-linux-musl.tar.gz"
      sha256 "68744338261ec23dc68e176079f9eb166beed4112287aafd10ee59fa57e79dd6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.357/arugula-0.70.357-aarch64-unknown-linux-musl.tar.gz"
      sha256 "610dd5c79185f7cd024e48683ab315923d755b2d0409b5afa708d1246c61bcf1"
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
