# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.276"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.276/arugula-0.70.276-x86_64-apple-darwin.tar.gz"
      sha256 "326ca3fc48d92799d5e2887f4b34176dee201df6869046c61eae2c7a4c41658c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.276/arugula-0.70.276-aarch64-apple-darwin.tar.gz"
      sha256 "7d4ef4345f6ea778539b8fb1d522cd84bdfd93bb2b85e4191ad9f1d6f7443cbb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.276/arugula-0.70.276-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38b25fdd6047c2ac8e3b8bb52fab874f8e9e66a00b54b719b54c25d7fb3e414b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.276/arugula-0.70.276-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1cfc6915279643e99dcd2ea21e0695651bb61c3d2ab8b525c83f6c08416d1884"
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
