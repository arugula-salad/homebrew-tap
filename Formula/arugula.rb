# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.252"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.252/arugula-0.70.252-x86_64-apple-darwin.tar.gz"
      sha256 "37642f92d7eacacb7da648c43168f1e196f86e15fe5a7b079bb8421bf0730c7c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.252/arugula-0.70.252-aarch64-apple-darwin.tar.gz"
      sha256 "3982d503d6be511ea8a2c1b6c7da09aacb4887545f013f073c98239d1bfad967"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.252/arugula-0.70.252-x86_64-unknown-linux-musl.tar.gz"
      sha256 "019a240db95f0f1f9defc7f68af58d02efa9e4f202061a8ff7c074adea144c31"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.252/arugula-0.70.252-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ea9ec6fecd876584f4b4469c344e5e6f318beef67155d95fe2de04a933fbba35"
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
