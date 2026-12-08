# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.259"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.259/arugula-0.70.259-x86_64-apple-darwin.tar.gz"
      sha256 "4ab2cb16e8ea7f14cf9cea56d281739a2f80057509b0f89504599c3e8ae46dbe"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.259/arugula-0.70.259-aarch64-apple-darwin.tar.gz"
      sha256 "778dd083123b3de99f31c4f5499f147dbc0d3a716a9dd6bc7ace9b01d6648fc7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.259/arugula-0.70.259-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f2cea73ea27dc037af21e32f46a82b010768b07daafa342598b1493e06d8900"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.259/arugula-0.70.259-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05be6e722d4c4cc201eef78ed727f24a0940a6850fc3da6400e19896cfc4a59f"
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
