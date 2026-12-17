# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.350"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.350/arugula-0.70.350-x86_64-apple-darwin.tar.gz"
      sha256 "206163155f0c6a4f1687288797eb1dabba3eeb4364da8ff0ca1a5b035c552868"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.350/arugula-0.70.350-aarch64-apple-darwin.tar.gz"
      sha256 "30ba194ac4ffb80b82fdf3c34fa129e9243e1407100b90b31d11492cbee247d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.350/arugula-0.70.350-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5cc1af8196393a2f16ef729e63fa403c0ee98726270951e0bfbd540fc53b4e10"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.350/arugula-0.70.350-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e37594f05156f6f35b7dd37d0a25597945fac23b8c7fd1d91dea9f34f6b0892"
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
