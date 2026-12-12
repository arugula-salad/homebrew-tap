# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.305"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.305/arugula-0.70.305-x86_64-apple-darwin.tar.gz"
      sha256 "fde9aa56652037e9e1cf4baf6e52c4bc408f28413f7d511e9a4d45c529c50b27"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.305/arugula-0.70.305-aarch64-apple-darwin.tar.gz"
      sha256 "f13b11910b151e5c3a304a40df759f0675bc43279630ceaa0ccaffb1407aed6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.305/arugula-0.70.305-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7377e61c5834e7264233586ff9c78c6821abc484e4f9758bfe95bdd1d2ead37e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.305/arugula-0.70.305-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ee528dfcb71e7a73ef24430f3f90a65b20e7348bcab4eb13257dbd9847e7892"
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
