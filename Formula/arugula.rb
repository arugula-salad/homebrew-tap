# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.218"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.218/arugula-0.70.218-x86_64-apple-darwin.tar.gz"
      sha256 "331586d26d96528e3686eea58a946e6befae5f63fbdd5fd7c500b7c9561c96c8"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.218/arugula-0.70.218-aarch64-apple-darwin.tar.gz"
      sha256 "9717581ac3b73b0de2cc127b2ea3eff347302fcda941e86ea68ede1feddf0c08"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.218/arugula-0.70.218-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85d61cf7b76a55cfb2550a709d4cbc67a78089d5543064f1b9f70092667a464e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.218/arugula-0.70.218-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8caf7b7372a9ad66707907abe3e580e8bab94e93aa62e82a231e1b63b67a457"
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
