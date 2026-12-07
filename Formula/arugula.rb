# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.243"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.243/arugula-0.70.243-x86_64-apple-darwin.tar.gz"
      sha256 "9f3630f97972062685deb247452e0b9cd0ae0cff59a140029a8eee452074894d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.243/arugula-0.70.243-aarch64-apple-darwin.tar.gz"
      sha256 "b35da1e230ea1707fe13d8321ef6257177a8822782992b2067714ba5e30a73ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.243/arugula-0.70.243-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42965f5a3694152bcc8b7af2869ac809b47976f3600d879902dd28c479d44cab"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.243/arugula-0.70.243-aarch64-unknown-linux-musl.tar.gz"
      sha256 "404871750751614110ad2ff45798a4fb04d952134858973c835c907d955ba78f"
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
