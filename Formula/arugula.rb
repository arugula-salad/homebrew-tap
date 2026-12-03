# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.209"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.209/arugula-0.70.209-x86_64-apple-darwin.tar.gz"
      sha256 "cb40f9a1a05feda2de2874965e71333dea2860c3096a1445952273e7f15630ba"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.209/arugula-0.70.209-aarch64-apple-darwin.tar.gz"
      sha256 "55a0a1135cfec087ceec44330399d8b771aaa6617f76fdddd22d1e43af3a7ab6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.209/arugula-0.70.209-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ad3df1e781565bcd1b46f695babd0d84729a52d73846da1e25a555d9658381a9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.209/arugula-0.70.209-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d28bb150e7fd4454ecb86b10617e50f1e74f9e74bf69fad2d8ef7b8ed968ce42"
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
