# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.317"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.317/arugula-0.70.317-x86_64-apple-darwin.tar.gz"
      sha256 "946cfcc5488031d62915531e62e6ac995a8f46ad1671be0dee0daa2754653be9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.317/arugula-0.70.317-aarch64-apple-darwin.tar.gz"
      sha256 "d969cdf41a6e7d1b81f31fcbbdbd2175c9baf9d29372b0354062cdf75d2d9007"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.317/arugula-0.70.317-x86_64-unknown-linux-musl.tar.gz"
      sha256 "74406ca333dc76c6f2b7eed7882888ac2282bc8ba7a09ebb82e14bb289d18a0d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.317/arugula-0.70.317-aarch64-unknown-linux-musl.tar.gz"
      sha256 "607d7dcd2471b187ea2c06159f722b5555a353a6d9e472849f04342f5aa9b2d8"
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
