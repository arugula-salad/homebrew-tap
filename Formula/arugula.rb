# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.168"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.168/arugula-0.70.168-x86_64-apple-darwin.tar.gz"
      sha256 "90b046f413e4370bf459bc12ef8592f84289f72057946b6100989c7c9d2ba598"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.168/arugula-0.70.168-aarch64-apple-darwin.tar.gz"
      sha256 "43b9235fb12d2ed2b73813af896e5d0a650989bb207d429621d9caca8e5944e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.168/arugula-0.70.168-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f8b3530fe803dfc066f7283354006ddcb19ae32b323d64dbee77cbbdc1fb269"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.168/arugula-0.70.168-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ccb654bc02fb82f12771aac92782a8ed570297969d7449aadfc7804f9c46b20b"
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
