# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.324"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.324/arugula-0.70.324-x86_64-apple-darwin.tar.gz"
      sha256 "0e112b36fde94af35d0137d78174d2d601a167862170eb0841b52b2ff0427571"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.324/arugula-0.70.324-aarch64-apple-darwin.tar.gz"
      sha256 "955270127c10b2c0f0226402a3dc5fe4fee049fe3b0a664c1afbea138a8e47bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.324/arugula-0.70.324-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06dcb1fda8b431fb2c6a0f37f2b0e93b7020371df8fd38b7626bc1bd7d4e0370"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.324/arugula-0.70.324-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b8f4c494ffcd5ed2963ee20f516b7bf360543ab00f2a2b3c80c4f73ff4627fe8"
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
