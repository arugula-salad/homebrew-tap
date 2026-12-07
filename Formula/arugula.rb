# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.246"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.246/arugula-0.70.246-x86_64-apple-darwin.tar.gz"
      sha256 "4b373c383fa61ed822ce5e3f7034eafc43b9288db54fdc5ed8d0c8c4565b1793"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.246/arugula-0.70.246-aarch64-apple-darwin.tar.gz"
      sha256 "e9f1db46483296e863f923cffd84ae8db5342e862b26e9905c29b67cb26711d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.246/arugula-0.70.246-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2cf939b7582d1de162a6708306d0580eb2b3e9e32d1deecf6e6532ff9ad3b20"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.246/arugula-0.70.246-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a8e335b391bb455387ed67c3d59e0c0f3c6dbd97ffac7b5b1289d5dd18a16272"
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
