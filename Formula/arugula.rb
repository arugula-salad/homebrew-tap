# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.325"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.325/arugula-0.70.325-x86_64-apple-darwin.tar.gz"
      sha256 "09e33d69c259d99c448239bfb52f6a10d164fc8eb10dc974aa38f37b2a23af27"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.325/arugula-0.70.325-aarch64-apple-darwin.tar.gz"
      sha256 "e73f05513346fa8e1a74c1966e0052e6ac007f1f2f41e917b0407b6155e4d947"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.325/arugula-0.70.325-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a02b8c5ff68bc0b8a9a651e8920b2ca60a4fad61fd533d19c40fee36f89ccccd"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.325/arugula-0.70.325-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c9b69be530bc2d1910ba526f976fc33c9fbaa32538443a9c70bf65a85dc14e9"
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
