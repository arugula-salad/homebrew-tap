# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.320"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.320/arugula-0.70.320-x86_64-apple-darwin.tar.gz"
      sha256 "f6a2352da389fb5561ea8bc4ed6c8ec289deee79a1788b580eb42ee28ae631cb"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.320/arugula-0.70.320-aarch64-apple-darwin.tar.gz"
      sha256 "e84a7d5ca5a523eeb35750f378c5e431ef75492100d9f12a0dba169e5379f8f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.320/arugula-0.70.320-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d45196aa0b58a226eb89d51d681b91ec65f2644ee824c9c405c24f9ca35002d5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.320/arugula-0.70.320-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd546ece6e3fd619c9bd5820d22f0dcd3256cfd53d8a70e52bcfff3d2b30e368"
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
