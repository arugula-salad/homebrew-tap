# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.345"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.345/arugula-0.70.345-x86_64-apple-darwin.tar.gz"
      sha256 "1cd453d80ffbfeae2a6ab1c552169c549c4632c09b41bba5fe66c6cc520d33f1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.345/arugula-0.70.345-aarch64-apple-darwin.tar.gz"
      sha256 "6e4f94edf2b3c52f4fb003be683fdaa50986875185c41b7f5aba82a53b7f24ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.345/arugula-0.70.345-x86_64-unknown-linux-musl.tar.gz"
      sha256 "733382ed17babe70218e56fe04908b5a3dbd9123c95592ae10e1bcd186a3b423"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.345/arugula-0.70.345-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae61c478d7bec0b0e12e60a3b02e9049615454713d5f0712998b76fd5dd8267d"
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
